#!/bin/bash

# Check if neofetch should run
if [ -z "$NO_NEOFETCH" ]; then
  export NO_NEOFETCH=1
  neofetch  # Displays system information when the terminal opens
  
  ps  # Displays a list of current processes
  
  fortune | cowsay  # Displays a random fortune with a cow ASCII graphic
fi

# Check if CAVA (audio visualizer) should run
if [ -z "$NO_CAVA" ]; then
  export NO_CAVA=1

  # Opens a new terminal to run CAVA, an audio visualizer
  gnome-terminal -- bash -c "cava; exec bash" &

  # Adjusts the position of the active terminal window
  wmctrl -r :ACTIVE: -e 0,400,1000,-1,-1
fi

# --- How to Add This Script to Your .bashrc File ---
# 1. Open your .bashrc file for editing:
#    nano ~/.bashrc
#
# 2. Append the following line at the end of the file:
#    source /path/to/your/script.sh
#
#    Replace "/path/to/your/script.sh" with the actual path to this script.
#
# 3. Save the file and exit (Ctrl+O, Enter, Ctrl+X in nano).
#
# 4. Reload the .bashrc file to apply the changes:
#    source ~/.bashrc
#
# Now, this script will execute automatically each time a new terminal session starts.
