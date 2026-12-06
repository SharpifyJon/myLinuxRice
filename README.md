# myLinuxRice
My Linux rice for Artix. Uses bspwm as the DE with Polybar and sxhkd.

This repo is designed so that someone can copy the folders into their ~/.config/ folder, reload bspwm, and have it apply. sxhkd and bspwm folders are not needed. They are for me to setup my environment. If someone wants their environment to look like mine, just copy the polybar folder and add a new line to their bspwm configuration file that starts polybar. Eg: "polybar".

bspwm is the environment setup for the DE. Not usefull to someone other than me.
sxhkd is just my keyboard shortcuts. Not really usefull to someone other than me.


The scripts are in the Polybar folder because Polybar is the one that uses them. Each script is pretty simple. Get something to display, format the string to display, return that string for Polybar to display. Polybar has modules that is an individual thing that it formats and displays on the bar. Each script solves a problem with Polybar's built-in modules. 

**wlan.sh is the script I am most proud of.** Polybar's default wlan/wifi/internet module does not support clicking on it and changing what it displays like its date module does. Its date module allows for the user to click on it and toggle it between showing the full date (year, month, date, hour, minute, second) and just the time (hour, minute). I wanted something similar except for the wifi connection. I wanted it to toggle between showing the connection SSID and an expanded version with its SSID, interface (like wifi or ethernet) and the client IP. Polybar supports executing something based on a click. So I configured the module in config.ini to change the state in a state file that wlan.sh reads. Wlan.sh takes the state from the state file and returns just the SSID or the SSID, interface and IP to Polybar. Even though wlan.sh is very simple, it is the best example of coding I have that has a real purpose. 

bat.sh shows the battery percentage with a colored "+" or "-" based on if the batter is charging. The default Polybar module cannot indicate if it is charging or not.

brightness.sh does exactly what the default Polybar module should have done. The default module calculated the percentage wrong. At 100% brightness, Polybar would say it is at 87%.

cpu-temp.sh displays the CPU usage percent and temperature. I could not get Polybar to display two things in the same module. Instead I made a script that gets both pieces of information and returns them as a single string that Polybar can display. It simply puts gets two values, formats them and then returns them as a string.
