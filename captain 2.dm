turf
	npc6
		Sailor2
		icon = 'shopkeeper.dmi'
		density = 1
		verb
			Go_Sailing()
				set src in oview(1)
				switch(alert("Do you want to go sail on the open seas?","Sail?","Yes","No"))
					if("Yes")
						usr.icon='ship1.dmi'
						usr.loc=locate(23,117,2)
						usr << "<B>You get on your ship"
					if("No")
						usr.loc=locate(90,121,1)
turf
	npc7
		Dock2
		icon = 'dock 2.dmi'
		density = 1
		verb
			Land()
				set src in oview(1)
				switch(alert("Do you want to land at Apple Island?","Dock","Yes","No"))
					if("Yes")
						usr.icon='player.dmi'
						usr.loc=locate(90,122,1)
						usr << "<B>You land at Apple Island"
					if("No")
						usr.loc=locate(23,117,2)