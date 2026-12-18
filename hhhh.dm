turf/Bartender
	icon = 'shopkeeper.dmi'
	verb
		Buy()
			set src in view(2)
			switch(input("What do you wanna buy?","Buying" )in list("Beer","Margarita","Wine","Nothing"))
				if("Beer")
					if(usr.Money >= 15)
						usr <<"You order your beer"
						new/obj/Beer(usr)
						usr.Money -= 15
					else
						usr <<"You need 15 gold"
				if("Margarita")
					if(usr.Money >= 30)
						usr <<"You order your margarita"
						new/obj/Margarita(usr)
						usr.Money -= 30
					else
						usr <<"You need 30 Money"
						usr <<"Fine."
				if("Wine")
					if(usr.Money >= 30)
						usr <<"You order your wine"
						new/obj/BottelofWine(usr)
						usr.Money -= 30
					else
						usr <<"You need 30 Money"
						usr <<"Fine."
				if("nothing")
					..()
turf/Electronics_Store
	icon = 'pc.dmi'
	verb
		Buy()
			set src in view(2)
			switch(input("What do you wanna buy?","Buying" )in list("Tag Game Online","Nothing"))
				if("Tag Game Online")
					if(usr.Money >= 500)
						usr <<"You buy Tag Game Online"
						new/obj/Tag_Online_Game(usr)
						usr.Money -= 500
					else
						usr <<"You need 500 gold"
				if("nothing")
					..()
