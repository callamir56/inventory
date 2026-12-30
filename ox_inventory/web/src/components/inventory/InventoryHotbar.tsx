import React, { useState } from 'react';
import { getItemUrl, isSlotWithItem } from '../../helpers';
import useNuiEvent from '../../hooks/useNuiEvent';
import { Items } from '../../store/items';
import WeightBar from '../utils/WeightBar';
import { useAppSelector } from '../../store';
import { selectLeftInventory } from '../../store/inventory';
import { SlotWithItem } from '../../typings';
import Fade from '../utils/transitions/Fade';

const InventoryHotbar: React.FC = () => {
  // Visible on load in browser previews; the game client drives it with the TAB event.
  const [hotbarVisible, setHotbarVisible] = useState(import.meta.env.DEV);
  const items = useAppSelector(selectLeftInventory).items.slice(0, 5);
  const [handle, setHandle] = useState<ReturnType<typeof setTimeout>>();

  useNuiEvent('toggleHotbar', () => {
    if (hotbarVisible) {
      setHotbarVisible(false);
      return;
    }

    if (handle) clearTimeout(handle);
    setHotbarVisible(true);
    setHandle(setTimeout(() => setHotbarVisible(false), 4000));
  });

  return (
    <Fade in={hotbarVisible}>
      <aside className="hotbar-rail" aria-label="Quick slots">
        <header className="hotbar-rail-header">
          <span>Quick slots</span>
          <em>{items.length} / 5</em>
        </header>
        <ul className="hotbar-list">
          {items.map((item, index) => {
            const filled = isSlotWithItem(item);
            const slotItem = filled ? (item as SlotWithItem) : null;
            const label = slotItem
              ? slotItem.metadata?.label || Items[slotItem.name]?.label || slotItem.name
              : 'Empty slot';
            const count = slotItem?.count && slotItem.count > 1 ? `${slotItem.count.toLocaleString('en-US')}x` : null;
            const durability = slotItem?.durability;

            return (
              <li
                className={`hotbar-row ${filled ? 'hotbar-row--filled' : 'hotbar-row--empty'}`}
                key={`hotbar-${item.slot}`}
                style={{ '--row-index': index } as React.CSSProperties}
              >
                <div
                  className="hotbar-row-thumb"
                  style={slotItem?.name ? { backgroundImage: `url("${getItemUrl(slotItem)}")` } : undefined}
                />
                <div className="hotbar-row-body">
                  <span className="hotbar-row-label">{label}</span>
                  {durability !== undefined && <WeightBar percent={durability} durability />}
                </div>
                <div className="hotbar-row-trailing">
                  {count && <span className="hotbar-row-count">{count}</span>}
                  <span className="hotbar-row-key">{item.slot}</span>
                </div>
              </li>
            );
          })}
        </ul>
      </aside>
    </Fade>
  );
};

export default InventoryHotbar;
