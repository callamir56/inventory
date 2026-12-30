import InventoryComponent from './components/inventory';
import useNuiEvent from './hooks/useNuiEvent';
import { Items } from './store/items';
import { Locale } from './store/locale';
import { setImagePath } from './store/imagepath';
import { setupInventory } from './store/inventory';
import { Inventory } from './typings';
import { useAppDispatch } from './store';
import { debugData } from './utils/debugData';
import DragPreview from './components/utils/DragPreview';
import { fetchNui } from './utils/fetchNui';
import { useDragDropManager } from 'react-dnd';
import KeyPress from './components/utils/KeyPress';

// Browser-only fixture for UI development. debugData is stripped from normal NUI behaviour.
debugData([
  {
    action: 'setupInventory',
    data: {
      leftInventory: {
        id: 'preview-player',
        type: 'player',
        slots: 50,
        label: 'Alex Morgan',
        weight: 8420,
        maxWeight: 50000,
        items: [
          {
            slot: 1,
            name: 'WEAPON_CARBINERIFLE',
            weight: 3100,
            count: 1,
            durability: 82,
            metadata: { label: 'Carbine Rifle', ammo: 28, imageurl: '/images/WEAPON_CARBINERIFLE.png' },
          },
          {
            slot: 2,
            name: 'WEAPON_COMBATPISTOL',
            weight: 1150,
            count: 1,
            durability: 64,
            metadata: { label: 'Combat Pistol', ammo: 12, imageurl: '/images/WEAPON_COMBATPISTOL.png' },
          },
          {
            slot: 3,
            name: 'radio',
            weight: 250,
            count: 1,
            metadata: { label: 'Encrypted Radio', imageurl: '/images/radio.png' },
          },
          {
            slot: 4,
            name: 'phone',
            weight: 190,
            count: 1,
            metadata: { label: 'Phone', imageurl: '/images/phone.png' },
          },
          {
            slot: 5,
            name: 'bandage',
            weight: 110,
            count: 3,
            metadata: { label: 'Bandage', imageurl: '/images/bandage.png' },
          },
          {
            slot: 6,
            name: 'armour',
            weight: 2200,
            count: 1,
            durability: 92,
            metadata: { label: 'Body Armour', imageurl: '/images/armour.png' },
          },
          { slot: 7, name: 'water', weight: 500, count: 4, metadata: { label: 'Water', imageurl: '/images/water.png' } },
          { slot: 8, name: 'burger', weight: 250, count: 2, metadata: { label: 'Burger', imageurl: '/images/burger.png' } },
          { slot: 9, name: 'money', weight: 0, count: 2450, metadata: { label: 'Cash', imageurl: '/images/money.png' } },
          { slot: 11, name: 'lockpick', weight: 180, count: 2, durability: 48, metadata: { label: 'Lockpick', imageurl: '/images/lockpick.png' } },
          { slot: 14, name: 'ammo-9', weight: 12, count: 48, metadata: { label: '9mm Ammo', imageurl: '/images/ammo-9.png' } },
        ],
      },
      rightInventory: {
        id: 'preview-drop',
        type: 'newdrop',
        slots: 50,
        label: 'Ground Drop',
        weight: 5240,
        maxWeight: 50000,
        items: [
          { slot: 1, name: 'medikit', weight: 900, count: 2, metadata: { label: 'Medical Kit', imageurl: '/images/medikit.png' } },
          { slot: 2, name: 'advancedkit', weight: 1250, count: 1, metadata: { label: 'Repair Kit', imageurl: '/images/advancedkit.png' } },
          { slot: 3, name: 'ammo-rifle', weight: 18, count: 90, metadata: { label: 'Rifle Ammo', imageurl: '/images/ammo-rifle.png' } },
          { slot: 6, name: 'garbage', weight: 120, count: 3, metadata: { label: 'Scrap Parts', imageurl: '/images/scrapmetal.png' } },
          { slot: 8, name: 'carkey', weight: 10, count: 1, metadata: { label: 'Spare Key', imageurl: '/images/carkey.png' } },
        ],
      },
    },
  },
]);

debugData(
  [
    {
      action: 'healthState',
      data: { health: 68, injuries: { rightArm: true }, sex: 'male' },
    },
  ],
  1200
);

const App: React.FC = () => {
  const dispatch = useAppDispatch();
  const manager = useDragDropManager();

  useNuiEvent<{
    locale: { [key: string]: string };
    items: typeof Items;
    leftInventory: Inventory;
    imagepath: string;
  }>('init', ({ locale, items, leftInventory, imagepath }) => {
    for (const name in locale) Locale[name] = locale[name];
    for (const name in items) Items[name] = items[name];

    setImagePath(imagepath);
    dispatch(setupInventory({ leftInventory }));
  });

  fetchNui('uiLoaded', {});

  useNuiEvent('closeInventory', () => {
    manager.dispatch({ type: 'dnd-core/END_DRAG' });
  });

  return (
    <div className="app-wrapper">
      <InventoryComponent />
      <DragPreview />
      <KeyPress />
    </div>
  );
};

addEventListener('dragstart', function (event) {
  event.preventDefault();
});

// Browser-only: TAB opens the quick slot rail so it can be reviewed in a normal
// browser without the game client sending the NUI event.
if (import.meta.env.DEV) {
  addEventListener('keydown', function (event) {
    if (event.key !== 'Tab') return;
    event.preventDefault();
    window.dispatchEvent(new MessageEvent('message', { data: { action: 'toggleHotbar' } }));
  });
}

export default App;
