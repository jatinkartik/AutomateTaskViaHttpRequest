username="JatinPersonal"

# Clear all sessions
for tty in $(who | awk -v user="$username" '$1==user {print $2}'); do
  echo -e "\033c" | sudo tee /dev/$tty > /dev/null
done

sudo pkill -u "$username" sshd
