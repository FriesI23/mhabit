import React from 'react';

interface CircularScoreRingProps {
  score: number; // 0..100
  color: string;
  size?: number;
  strokeWidth?: number;
  showText?: boolean;
}

export const CircularScoreRing: React.FC<CircularScoreRingProps> = ({
  score,
  color,
  size = 34,
  strokeWidth = 4.5,
  showText = false,
}) => {
  const clamped = Math.max(0, Math.min(100, score));
  const radius = (size - strokeWidth) / 2;
  const circumference = 2 * Math.PI * radius;
  const dashOffset = circumference * (1 - clamped / 100);

  return (
    <div
      className="relative inline-flex items-center justify-center shrink-0 select-none"
      style={{ width: size, height: size }}
      title={`Score: ${clamped.toFixed(2)}`}
    >
      <svg width={size} height={size} className="-rotate-90">
        <circle
          cx={size / 2}
          cy={size / 2}
          r={radius}
          fill="none"
          stroke="currentColor"
          strokeWidth={strokeWidth}
          className="text-neutral-200 dark:text-neutral-700/80"
        />
        {clamped > 0 && (
          <circle
            cx={size / 2}
            cy={size / 2}
            r={radius}
            fill="none"
            stroke={color}
            strokeWidth={strokeWidth}
            strokeDasharray={circumference}
            strokeDashoffset={dashOffset}
            strokeLinecap="round"
            className="transition-all duration-300 ease-out"
          />
        )}
      </svg>
      {showText && (
        <span className="absolute text-[10px] font-semibold text-neutral-700 dark:text-neutral-200">
          {Math.round(clamped)}
        </span>
      )}
    </div>
  );
};
