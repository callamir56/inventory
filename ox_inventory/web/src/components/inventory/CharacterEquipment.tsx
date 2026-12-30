import React, { useState } from 'react';
import { useAppSelector } from '../../store';
import { selectLeftInventory } from '../../store/inventory';
import useNuiEvent from '../../hooks/useNuiEvent';
import InventorySlot from './InventorySlot';

const equipmentSlots = [
  { slot: 1, label: 'PRIMARY', position: 'primary' },
  { slot: 2, label: 'SECONDARY', position: 'secondary' },
  { slot: 3, label: 'UTILITY', position: 'utility' },
  { slot: 4, label: 'GEAR', position: 'gear' },
  { slot: 5, label: 'POCKET', position: 'pocket' },
] as const;

const isVestItem = (itemName: string) => /armou?r|vest|bulletproof/.test(itemName.toLowerCase());

type BodyPart = 'head' | 'torso' | 'leftArm' | 'rightArm' | 'leftLeg' | 'rightLeg';

type MannequinSex = 'male' | 'female';

type HealthState = {
  health: number;
  injuries?: Partial<Record<BodyPart, boolean>>;
  sex?: string | number;
};

const normalizeSex = (sex?: string | number): MannequinSex => {
  const value = String(sex ?? 'male').toLowerCase();
  return ['f', 'female', 'famale', 'woman', '1'].includes(value) ? 'female' : 'male';
};

const bodyParts: Array<{ name: BodyPart; path: string }> = [
  {
    name: 'head',
    path: 'M150 76C150 25 177 0 220 0s70 25 70 76c0 52-27 82-70 82s-70-30-70-82Z',
  },
  {
    name: 'torso',
    path: 'M176 101c14-9 29-13 44-13s30 4 44 13l40 22c17 16 22 47 15 84l-25 140c-16 19-36 29-74 29s-58-10-74-29l-25-140c-7-37-2-68 15-84l40-22Z',
  },
  {
    // Front-facing body: the character's right side appears on screen-left.
    name: 'rightArm',
    path: 'M125 130c-22 12-32 42-37 82L73 326c-3 23 2 58 10 81 7 17 23 20 33 6 5-11 4-27 0-39l12-38 22-127c4-32-2-67-25-79Z',
  },
  {
    name: 'leftArm',
    path: 'M315 130c22 12 32 42 37 82l15 114c3 23-2 58-10 81-7 17-23 20-33 6-5-11-4-27 0-39l-12-38-22-127c-4-32 2-67 25-79Z',
  },
  {
    name: 'rightLeg',
    path: 'M55 335h165v385H55Z',
  },
  {
    name: 'leftLeg',
    path: 'M220 335h165v385H220Z',
  },
];

const CharacterEquipment: React.FC = () => {
  const inventory = useAppSelector(selectLeftInventory);
  const [healthState, setHealthState] = useState<HealthState>({ health: 100, injuries: {}, sex: 'male' });

  useNuiEvent<HealthState>('healthState', (data) => {
    setHealthState({
      health: Math.max(0, Math.min(100, data.health ?? 100)),
      injuries: data.injuries || {},
      sex: normalizeSex(data.sex),
    });
  });

  const isInjured = healthState.health < 100;
  const mannequinSex = normalizeSex(healthState.sex);
  const mannequinImage = `../images/human-${mannequinSex}.png`;
  const vestItem = inventory.items.find((slot) => slot.slot === 6) || { slot: 6 };

  return (
    <section className={`character-panel ${isInjured ? 'character-panel--injured' : ''}`} aria-label="Equipment slots">
      <div className="character-panel-header">
        <p>Equipment</p>
        <span>Drag items here</span>
      </div>

      <div className="character-visual">
        <div
          className={`character-body ${isInjured ? 'character-body--injured' : ''}`}
          style={{ '--mannequin-mask': `url("${mannequinImage}")` } as React.CSSProperties}
        >
          <img src={mannequinImage} alt={`${mannequinSex} inventory character`} draggable={false} />
          <svg className="body-damage-overlay" viewBox="0 0 440 720" aria-hidden="true">
            {bodyParts.map((part) => (
              <path
                key={part.name}
                d={part.path}
                className={isInjured && healthState.injuries?.[part.name] ? 'body-region body-region--damaged' : 'body-region'}
              />
            ))}
          </svg>
        </div>

        {equipmentSlots.map((equipment) => {
          const item = inventory.items.find((slot) => slot.slot === equipment.slot) || { slot: equipment.slot };

          return (
            <div className={`equipment-slot equipment-slot--${equipment.position}`} key={equipment.slot}>
              <span className="equipment-slot-label">{equipment.label}</span>
              <div className="equipment-slot-target">
                <InventorySlot
                  item={item}
                  inventoryType={inventory.type}
                  inventoryGroups={inventory.groups}
                  inventoryId={inventory.id}
                />
                <kbd>{equipment.slot}</kbd>
              </div>
            </div>
          );
        })}
      </div>

      <div className="vest-slot-panel">
        <div className="vest-slot-copy">
          <svg viewBox="0 0 24 24" aria-hidden="true">
            <path d="m8 4 4-2 4 2 3 4-3 2v10H8V10L5 8l3-4Z" />
            <path d="M10 3.2 12 7l2-3.8M8 11h8" />
          </svg>
          <div>
            <p>Armour vest</p>
            <span>Vest item only</span>
          </div>
        </div>
        <div className="vest-slot-target">
          <InventorySlot
            item={vestItem}
            inventoryType={inventory.type}
            inventoryGroups={inventory.groups}
            inventoryId={inventory.id}
            acceptItem={isVestItem}
          />
          <kbd>6</kbd>
        </div>
      </div>
    </section>
  );
};

export default CharacterEquipment;
