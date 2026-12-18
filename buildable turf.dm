turf
	buildableturf
		Grass
		icon = 'grass.dmi'
		verb
			Plant()
				set src in oview(0)
				set category="Farmer"
				switch(input("What do you want to plant?","Planting...")in list("Corn","Suger"))
					if("Corn")
						if(usr.Money >= 5)
							new/obj/Seeds(usr.loc)
							sleep(100)
							var/obj/Corn/C = new/obj/Corn(src.loc)
							C.o = usr
							usr.Money -=5
					else
						usr <<"You need 5 money to plant Corn"
			Build()
				set src in oview(0)
				set category="Carpender"
				switch(input("What do you want to build?","Building...")in list("Wood Floor","Red Floor","Bed","TV","Table","Chair","Slot Machine","Wood Wall"))
					if("Wood Floor")
						if(usr.Wood >= 1)
							new/turf/buildableturf2(usr.loc)
							usr << "<B>You build a wooden floor"
							usr.Wood -= 1
						else
							usr <<"You need 1 piece of wood"
					if("Red Floor")
						if(usr.Money >= 7)
							new/turf/buildableturf3(usr.loc)
							usr << "<B>You build a red floor"
							usr.Money -= 7
						else
							usr <<"You need 7 Money"
					if("Bed")
						if(usr.Wood >= 5)
							new/obj/bed(usr.loc)
							usr << "<B>You build a bed"
							usr.Wood-=5
						else
							usr <<"You need 5 pieces of wood"
					if("TV")
						if(usr.Money >= 50)
							new/obj/television(usr.loc)
							usr << "<B>You build a TV"
							usr.Money-=50
						else
							usr <<"You need 50 Money"
					if("Table")
						if(usr.Wood >= 5)
							new/obj/table(usr.loc)
							usr << "<B>You build a table"
							usr.Wood-=5
						else
							usr <<"You need 5 pieces of wood"
					if("Chair")
						if(usr.Wood >= 2)
							new/obj/chair(usr.loc)
							usr << "<B>You build a chair"
							usr.Wood-=2
						else
							usr <<"You need 2 pieces of wood"
					if("Slot Machine")
						if(usr.Money >= 1000)
							new/obj/Casino/SlotMachine(usr.loc)
							usr << "<B>You build a slot machine"
							usr.Money-=1000
						else
							usr <<"You need 1000 Money"
					if("Wood Wall")
						if(usr.Wood >= 10)
							new/turf/woodwall(usr.loc)
							usr << "<B>You build a wooden wall"
							usr.Wood-=10
						else
							usr <<"You need 10 pieces of wood"
turf
	buildableturf2
		Wood_Floor
		icon = 'woodfloor.dmi'
		verb
			Build()
				set src in oview(0)
				set category="Carpender"
				switch(input("What do you want to build?","Building...")in list("Wood Floor","Red Floor","Bed","TV","Table","Chair","Slot Machine","Wood Wall"))
					if("Wood Floor")
						if(usr.Wood >= 1)
							new/turf/buildableturf2(usr.loc)
							usr << "<B>You build a wooden floor"
							usr.Wood -= 1
						else
							usr <<"You need 1 piece of wood"
					if("Red Floor")
						if(usr.Money >= 7)
							new/turf/buildableturf3(usr.loc)
							usr << "<B>You build a red floor"
							usr.Money -= 7
						else
							usr <<"You need 7 Money"
					if("Bed")
						if(usr.Wood >= 5)
							new/obj/bed(usr.loc)
							usr << "<B>You build a bed"
							usr.Wood-=5
						else
							usr <<"You need 5 pieces of wood"
					if("TV")
						if(usr.Money >= 50)
							new/obj/television(usr.loc)
							usr << "<B>You build a TV"
							usr.Money-=50
						else
							usr <<"You need 50 Money"
					if("Table")
						if(usr.Wood >= 5)
							new/obj/table(usr.loc)
							usr << "<B>You build a table"
							usr.Wood-=5
						else
							usr <<"You need 5 pieces of wood"
					if("Chair")
						if(usr.Wood >= 2)
							new/obj/chair(usr.loc)
							usr << "<B>You build a chair"
							usr.Wood-=2
						else
							usr <<"You need 2 pieces of wood"
					if("Slot Machine")
						if(usr.Money >= 1000)
							new/obj/Casino/SlotMachine(usr.loc)
							usr << "<B>You build a slot machine"
							usr.Money-=1000
						else
							usr <<"You need 1000 Money"
					if("Wood Wall")
						if(usr.Wood >= 10)
							new/turf/woodwall(usr.loc)
							usr << "<B>You build a wooden wall"
							usr.Wood-=10
						else
							usr <<"You need 10 pieces of wood"
turf
	buildableturf3
		Red_Floor
		icon = 'redcarpet.dmi'
		verb
			Build()
				set src in oview(0)
				set category="Carpender"
				switch(input("What do you want to build?","Building...")in list("Wood Floor","Red Floor","Bed","TV","Table","Chair","Slot Machine","Wood Wall"))
					if("Wood Floor")
						if(usr.Wood >= 1)
							new/turf/buildableturf2(usr.loc)
							usr << "<B>You build a wooden floor"
							usr.Wood -= 1
						else
							usr <<"You need 1 piece of wood"
					if("Red Floor")
						if(usr.Money >= 7)
							new/turf/buildableturf3(usr.loc)
							usr << "<B>You build a red floor"
							usr.Money -= 7
						else
							usr <<"You need 7 Money"
					if("Bed")
						if(usr.Wood >= 5)
							new/obj/bed(usr.loc)
							usr << "<B>You build a bed"
							usr.Wood-=5
						else
							usr <<"You need 5 pieces of wood"
					if("TV")
						if(usr.Money >= 50)
							new/obj/television(usr.loc)
							usr << "<B>You build a TV"
							usr.Money-=50
						else
							usr <<"You need 50 Money"
					if("Table")
						if(usr.Wood >= 5)
							new/obj/table(usr.loc)
							usr << "<B>You build a table"
							usr.Wood-=5
						else
							usr <<"You need 5 pieces of wood"
					if("Chair")
						if(usr.Wood >= 2)
							new/obj/chair(usr.loc)
							usr << "<B>You build a chair"
							usr.Wood-=2
						else
							usr <<"You need 2 pieces of wood"
					if("Slot Machine")
						if(usr.Money >= 1000)
							new/obj/Casino/SlotMachine(usr.loc)
							usr << "<B>You build a slot machine"
							usr.Money-=1000
						else
							usr <<"You need 1000 Money"
					if("Wood Wall")
						if(usr.Wood >= 10)
							new/turf/woodwall(usr.loc)
							usr << "<B>You build a wooden wall"
							usr.Wood-=10
						else
							usr <<"You need 10 pieces of wood"
obj/Corn
	icon='Beer.dmi'
	icon_state="corn"
	var
		o
	verb
		get()
			set src in oview(0)
			src.Move(usr)
			usr << "[usr.name] gets [src.name]."
		drop()
			src.Move(usr.loc)
			usr << "[usr.name] drops [src.name]."
		eat()
			set src in usr
			usr<<"Yummy some corn"
			src.Hunger+=20
			del(src)