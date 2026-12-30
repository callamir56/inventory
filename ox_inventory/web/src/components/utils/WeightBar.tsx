import React, { useMemo } from 'react';

const WeightBar: React.FC<{ percent: number; durability?: boolean }> = ({ percent, durability }) => {
  const normalized = Math.max(0, Math.min(percent, 100));
  const color = useMemo(() => {
    if (durability) {
      if (normalized < 25) return '#e2687a';
      if (normalized < 55) return '#e3b169';
      return '#45cdb1';
    }

    if (normalized > 90) return '#e2687a';
    if (normalized > 72) return '#e3b169';
    return '#45cdb1';
  }, [durability, normalized]);

  return (
    <div className={durability ? 'durability-bar' : 'weight-bar'}>
      <div
        style={{
          visibility: normalized > 0 ? 'visible' : 'hidden',
          height: '100%',
          width: `${normalized}%`,
          backgroundColor: color,
          borderRadius: 999,
          transition: 'background 300ms ease, width 300ms ease',
        }}
      />
    </div>
  );
};

export default WeightBar;
