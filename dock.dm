turf
	npc5
		Dock1
		icon = 'dock 1.dmi'
		density = 1
		verb
			Land()
				set src in oview(1)
				switch(alert("Do you want to land at Mango Island?","Dock","Yes","No"))
					if("Yes")
						usr.icon='player.dmi'
						usr.loc=locate(118,108,1)
						usr << "<B>You land at Mango Island"
					if("No")
						usr.loc=locate(53,77,2)
turf
	npc15
		Sailor6
		icon = 'shopkeeper.dmi'
		density = 1
		verb
			Go_Sailing()
				set src in oview(1)
				switch(alert("Do you want to go sail on the open seas?","Sail?","Yes","No"))
					if("Yes")
						usr.icon='ship1.dmi'
						usr.loc=locate(56,89,2)
						usr << "<B>You get on your ship"
					if("No")
						usr.loc=locate(93,43,4)