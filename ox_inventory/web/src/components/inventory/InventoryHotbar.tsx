import React, { useState } from 'react';
import { getItemUrl, isSlotWithItem } from '../../helpers';
import useNuiEvent from '../../hooks/useNuiEvent';
import { Items } from '../../store/items';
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
        {items.map((item, index) => {
          const filled = isSlotWithItem(item);
          const slotItem = filled ? (item as SlotWithItem) : null;
          const label = slotItem
            ? slotItem.metadata?.label || Items[slotItem.name]?.label || slotItem.name
            : 'Empty';

          return (
            <div
              className={`hotbar-row ${filled ? 'hotbar-row--filled' : 'hotbar-row--empty'}`}
              key={`hotbar-${item.slot}`}
              style={{ '--row-index': index } as React.CSSProperties}
            >
              <span
                className="hotbar-row-thumb"
                style={slotItem?.name ? { backgroundImage: `url("${getItemUrl(slotItem)}")` } : undefined}
              />
              <span className="hotbar-row-label">{label}</span>
            </div>
          );
        })}
      </aside>
    </Fade>
  );
};

export default InventoryHotbar;
