turf
	npc13
		Dock5
		icon = 'dock 1.dmi'
		density = 1
		verb
			Land()
				set src in oview(1)
				switch(alert("Do you want to land at the Pineapple Island?","Dock","Yes","No"))
					if("Yes")
						usr.icon='player.dmi'
						usr.loc=locate(181,181,1)
						usr << "<B>You land at Pineapple Island"
					if("No")
						usr.loc=locate(22,93,2)