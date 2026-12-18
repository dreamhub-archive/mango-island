turf
	npc11
		Dock2
		icon = 'dock 2.dmi'
		density = 1
		verb
			Land()
				set src in oview(1)
				switch(alert("Do you want to land at the Prison Island?","Dock","Yes","No"))
					if("Yes")
						usr.icon='player.dmi'
						usr.loc=locate(24,119,1)
						usr << "<B>You land at Prison Island"
					if("No")
						usr.loc=locate(22,193,2)