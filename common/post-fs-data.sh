#!/system/bin/sh
# TouchBoost Optimizer - Battery Friendly by Luqman

BOOST_PATH="/sys/module/cpu_boost/parameters"

if [ -d "$BOOST_PATH" ]; then
  # Aktifkan boost saat input
  echo 1 > $BOOST_PATH/input_boost_enabled
  echo 1 > $BOOST_PATH/sched_boost_on_input

  # Delay sedikit biar CPU gak sering naik-turun
  echo 40 > $BOOST_PATH/input_boost_ms
  
  # CPU0 boost ke 1.1GHz saat sentuhan (hemat baterai)
  echo "0:1113600" > $BOOST_PATH/input_boost_freq
  
  # Governor settings - sedikit lebih ringan
  for cpu in /sys/devices/system/cpu/cpu*/cpufreq; do
    echo 1 > $cpu/interactive/io_is_busy 2>/dev/null
    echo 30000 > $cpu/interactive/timer_rate 2>/dev/null
    echo 1 > $cpu/interactive/boost 2>/dev/null
  done
fi
