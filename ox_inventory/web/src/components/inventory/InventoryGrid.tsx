import React, { useEffect, useMemo, useRef, useState } from 'react';
import { Inventory, InventoryType } from '../../typings';
import WeightBar from '../utils/WeightBar';
import InventorySlot from './InventorySlot';
import { getTotalWeight } from '../../helpers';
import { useAppSelector } from '../../store';
import { useIntersection } from '../../hooks/useIntersection';

const PAGE_SIZE = 30;

const InventoryGrid: React.FC<{ inventory: Inventory }> = ({ inventory }) => {
  const weight = useMemo(
    () => (inventory.maxWeight !== undefined ? Math.floor(getTotalWeight(inventory.items) * 1000) / 1000 : 0),
    [inventory.maxWeight, inventory.items]
  );
  const [page, setPage] = useState(0);
  const containerRef = useRef(null);
  const { ref, entry } = useIntersection({ threshold: 0.5 });
  const isBusy = useAppSelector((state) => state.inventory.isBusy);
  const isPlayer = inventory.type === InventoryType.PLAYER;
  const visibleItems = useMemo(
    () => (isPlayer ? inventory.items.filter((item) => item.slot > 6) : inventory.items),
    [inventory.items, isPlayer]
  );
  const pageItems = visibleItems.slice(0, (page + 1) * PAGE_SIZE);

  useEffect(() => {
    if (entry?.isIntersecting) setPage((previous) => previous + 1);
  }, [entry]);

  useEffect(() => setPage(0), [inventory.id, inventory.type]);

  return (
    <section
      className={`inventory-grid-wrapper inventory-grid-wrapper--${isPlayer ? 'player' : 'external'}`}
      data-inventory-type={inventory.type}
      style={{ pointerEvents: isBusy ? 'none' : 'auto' }}
    >
      <div className="inventory-grid-heading">
        <div className="inventory-grid-header-wrapper">
          <p>{inventory.label || (isPlayer ? 'Inventory' : 'Storage')}</p>
          {inventory.maxWeight ? (
            <span>
              {(weight / 1000).toLocaleString('en-us', { maximumFractionDigits: 2 })} /{' '}
              {(inventory.maxWeight / 1000).toLocaleString('en-us', { maximumFractionDigits: 2 })} kg
            </span>
          ) : null}
        </div>
        {inventory.maxWeight ? <WeightBar percent={(weight / inventory.maxWeight) * 100} /> : null}
      </div>

      <div className="inventory-grid-container" ref={containerRef}>
        {pageItems.map((item, index) => (
          <InventorySlot
            key={`${inventory.type}-${inventory.id}-${item.slot}`}
            item={item}
            ref={index === pageItems.length - 1 && pageItems.length < visibleItems.length ? ref : null}
            inventoryType={inventory.type}
            inventoryGroups={inventory.groups}
            inventoryId={inventory.id}
          />
        ))}
      </div>
    </section>
  );
};

export default InventoryGrid;
