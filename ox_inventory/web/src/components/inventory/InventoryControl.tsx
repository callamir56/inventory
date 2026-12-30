import React, { useEffect, useRef, useState } from 'react';
import { useDrop } from 'react-dnd';
import { useAppDispatch, useAppSelector } from '../../store';
import { selectItemAmount, setItemAmount } from '../../store/inventory';
import { DragSource } from '../../typings';
import { onUse } from '../../dnd/onUse';
import { onGive } from '../../dnd/onGive';
import { onDrop } from '../../dnd/onDrop';
import { fetchNui } from '../../utils/fetchNui';
import { Locale } from '../../store/locale';
import UsefulControls from './UsefulControls';

const formatAmount = (amount: number) => (amount > 0 ? amount.toLocaleString('en-US') : '0');
const digitsOnly = (value: string) => value.replace(/\D/g, '');

const InventoryControl: React.FC = () => {
  const itemAmount = useAppSelector(selectItemAmount);
  const dispatch = useAppDispatch();
  const [infoVisible, setInfoVisible] = useState(false);
  const [value, setValue] = useState(formatAmount(itemAmount));
  const inputRef = useRef<HTMLInputElement>(null);

  const [, use] = useDrop<DragSource>(() => ({
    accept: 'SLOT',
    drop: (source) => source.inventory === 'player' && onUse(source.item),
  }));
  const [, give] = useDrop<DragSource>(() => ({
    accept: 'SLOT',
    drop: (source) => source.inventory === 'player' && onGive(source.item),
  }));
  const [, drop] = useDrop<DragSource>(() => ({
    accept: 'SLOT',
    drop: (source) => source.inventory === 'player' && onDrop(source),
  }));

  const handleChange = (event: React.ChangeEvent<HTMLInputElement>) => {
    const amount = parseInt(digitsOnly(event.target.value), 10) || 0;
    setValue(formatAmount(amount));
    dispatch(setItemAmount(amount));
  };

  useEffect(() => setValue(formatAmount(itemAmount)), [itemAmount]);

  return (
    <>
      <UsefulControls infoVisible={infoVisible} setInfoVisible={setInfoVisible} />
      <div className="inventory-control">
        <div className="inventory-control-amount">
          <span>AMOUNT</span>
          <input
            className="inventory-control-input"
            type="text"
            inputMode="numeric"
            ref={inputRef}
            value={value}
            onChange={handleChange}
          />
        </div>
        <div className="inventory-control-actions">
          <button
            className="inventory-control-button inventory-control-button--primary"
            title="Drag an item here to use it"
            ref={(element) => use(element)}
          >
            {Locale.ui_use || 'Use'}
          </button>
          <button className="inventory-control-button" title="Drag an item here to give it" ref={(element) => give(element)}>
            {Locale.ui_give || 'Give'}
          </button>
          <button className="inventory-control-button" title="Drag an item here to drop it" ref={(element) => drop(element)}>
            {Locale.ui_drop || 'Drop'}
          </button>
          <button className="inventory-control-button" onClick={() => fetchNui('exit')}>
            {Locale.ui_close || 'Close'}
          </button>
        </div>
        <button className="inventory-control-help" onClick={() => setInfoVisible(true)} aria-label="Inventory help">
          ?
        </button>
      </div>
    </>
  );
};

export default InventoryControl;
