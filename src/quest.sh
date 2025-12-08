mkdir -p door_management_files/door_configuration
mkdir -p door_management_files/door_map
mkdir -p door_management_files/door_logs

for i in {1..10}; do echo "config" > door_management_files/door_configuration/file$i.conf; done
echo "map" > door_management_files/door_map/door_map_1.1
for i in {1..23}; do echo "log" > door_management_files/door_logs/log$i.log; done

echo 'echo Doors under control' > ai_door_control.sh
chmod +x ai_door_control.sh
