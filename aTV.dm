obj
	television
		icon='TV.dmi'
		density=1
		verb
			Watch_TV()
				set src in oview(3)
				if(usr.client.perspective==EYE_PERSPECTIVE)
					usr.client.eye=usr
					usr.client.perspective=MOB_PERSPECTIVE
					usr<<"You stop watching television."
					return
				switch(input("What channel do you want to watch?","Channel?")in list("Channel 1","Channel 2","Channel 3","Channel 4","Channel 5","Channel 6","Channel 7","Channel 8","Channel 9","Channel 10"))
					if("Channel 7")
						usr.client.eye=locate(6,189,3)
						usr.client.perspective=EYE_PERSPECTIVE
					if("Channel 3")
						usr.client.eye=locate(5,175,3)
						usr.client.perspective=EYE_PERSPECTIVE
					if("Channel 5")
						usr.client.eye=locate(6,163,3)
						usr.client.perspective=EYE_PERSPECTIVE
					else
						usr << "You just see black and white fuzz"
						return
				usr<<"You start watching television."
area
	teletotvstation1
		Entered(mob/M)
			M.loc = locate(16,189,3)
	teletooutside1
		Entered(mob/M)
			M.loc = locate(26,12,1)
	teletotvstation2
		Entered(mob/M)
			M.loc = locate(16,176,3)
	teletooutside2
		Entered(mob/M)
			M.loc = locate(6,39,1)
	teletotvstation3
		Entered(mob/M)
			M.loc = locate(16,161,3)
	teletooutside3
		Entered(mob/M)
			M.loc = locate(55,15,1)


