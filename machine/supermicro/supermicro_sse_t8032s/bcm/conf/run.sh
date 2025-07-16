#/bin/sh



run_32X400G()
{
echo -e "\nStarting with 32X400G(8 lanes)......\n\n"
cp smci_32x400-th4.yml config.yml
[ $(ps aux | grep bcm.user | wc -l) -lt 2 ] && ./bcm.user -y config.yml
}

run_default()
{
echo -e "\nStarting with default mode ......\n\n"
[ $(ps aux | grep bcm.user | wc -l) -lt 2 ] && ./bcm.user -y config.yml
}

bcm_menu()
{
cat << __START__

BCM menu :
Select one mode on the menu.  If no selection is made within 20 seconds,
The default mode will be launched automatically ...

1   - Start 32X400G(8 lanes)
__START__

echo -n "Select (1-1): "

read -t22 CHOICE

if kill -0 $! 2>/dev/null; then
kill -9 $!
sleep 1
fi >/dev/null 2>&1

if [ "$CHOICE" = "" ]
then
    CHOICE=1
    echo " "
fi

}

##############
# START HERE #
##############
cd /bcm-onie
bcm_menu
while true ; do

	case ${CHOICE} in
	"1") run_32X400G
		;;
	*) echo "Invalid option!  Displaying menu..."
		bcm_menu
		;;
	esac

	bcm_menu

done
