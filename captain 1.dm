turf
	npc4
		Sailor1
		icon = 'shopkeeper.dmi'
		density = 1
		verb
			Go_Sailing()
				set src in oview(1)
				switch(alert("Do you want to go sail on the open seas?","Sail?","Yes","No"))
					if("Yes")
						usr.icon='ship1.dmi'
						usr.loc=locate(54,77,2)
						usr << "<B>You get on your ship"
					if("No")
						usr.loc=locate(118,108,1)
turf
	npc14
		Dock2
		icon = 'Dock 3.dmi'
		icon_state="2"
		density = 1
		verb
			Land()
				set src in oview(1)
				switch(alert("Do you want to land at Freemans Island?","Dock","Yes","No"))
					if("Yes")
						usr.icon='player.dmi'
						usr.loc=locate(93,43,4)
						usr << "<B>You land at Freemans Island"
					if("No")
						usr.loc=locate(56,89,2)