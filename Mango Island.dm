world
	name = "Mango Island"
	hub = "Vessol.MangoIsland"
mob
	Energy=100
	maxenergy=100
	Hunger=100
	maxhunger=100
	Money=100
	Thirst=100
	maxthirst=100
	Wood=0
	Job
atom/movable/var
	Energy
	maxenergy
	Hunger
	maxhunger
	Money
	Thirst
	InSlotMachine
	maxthirst
	SlotMachine
	Wood
	Job
obj
	var
		sellamount = 0
mob
	Stat()
		statpanel("Vitals")
		stat("Energy: [Energy]/[maxenergy]")
		stat("Hunger: [Hunger]/[maxhunger]")
		stat("Money: [Money]")
		stat("Job: [Job]")
		stat("Wood: [Wood]")
		statpanel("Inventory",contents)
proc/blah()
    for(var/mob/m in world)
        m.Energy--
        m.Hunger--
    spawn(200)blah()
world/New()spawn(200)blah()

mob
	proc
		Death()
			if(istype(usr,src))
				set background=1
				spawn while(1)
					if(src.Hunger <= 0)
						usr <<"You die of starvation and lose all your money!"
						src.loc=locate(118,101,1)
						src.Money=0
						src.Hunger=src.maxhunger
					sleep(1)
mob/verb/Say(T as text)
	set category="Communication"
	view() << "[usr] says: [T]"
mob/verb/Shout(T as text)
	set category="Communication"
	world << "[usr] shouts: [T]"
mob/verb/Emote(T as text)
	set category="Communication"
	view() << "[usr] [T]"
mob/verb/Who(mob/M in world)
	usr << "<B>[M]'s BYOND key is [M.key]"
	usr << "<B>[M] is a [usr.Job]"
mob/verb/Whisper(var/mob/m in world,T as text)
	set category="Communication"
	usr << "<font color= blue>You whisper -[T]- to [m]"
	m << "<font color= red><font size= 1>[usr] whispers -[T]- to you."
mob/verb/Donate(N as num)
	var/comments = "I am glad to help Vessol build this game by donating some dimes."
	comments = input("Thank you for your donation it has helped me greatly!","Comments:",comments)//Gives the person a chance to input thier own donation comments
	if(usr.client.PayDimes(N,"Vessol",comments))
		world << "<font color= red><b>[usr] has donated [N] dime\s!"
		sleep(20)//Wait a little...
		world << "<font color= red>[usr] has donated for the game [comments]"
mob/var/locked=0
client
	North()
		if(mob.locked) return 0
		..()
	South()
		if(mob.locked) return 0
		..()
	East()
		if(mob.locked) return 0
		..()
	West()
		if(mob.locked) return 0
		..()
	Northeast()
		if(mob.locked) return 0
		..()
	Northwest()
		if(mob.locked) return 0
		..()
	Southeast()
		if(mob.locked) return 0
		..()
	Southwest()
		if(mob.locked) return 0
		..()
mob
	verb
		stop_watching_tv()
			if(src.client.perspective==EYE_PERSPECTIVE)
				src.client.eye=src
				src.client.perspective=MOB_PERSPECTIVE
				src<<"You stop watching television."
				src.locked=0
			else
				src<<"You are not watching television."
turf/fishingwater
	icon='Water.dmi'
	verb
		fish()
			set src in oview(1)
			for(var/obj/fishingrod/O in usr) //searches usr for /obj/fishingrod
				if(O!=null) //check if you have a fishing rod
					usr<<"You begin fishing." //tell the usr he is fishing [put your actions and stuff here]
					break //just incase you have more then one fishing rod, this will break the 'for' loop

//this can also be reversed
obj/fishingrod
	icon='games.dmi'
	icon_state="fishing rod"
	verb
		fish()
			set src in usr
			for(var/turf/water/T in oview(usr,1)) //searchs area around usr for /turf/water
				if(T!=null) //just in case
					usr<<"You begin fishing." //et cetera
					break //you know
			//if you want something to happen if the person doesnt have a rod, do this
			usr<<"You don't have a fishing rod!"
turf/stonepath
	icon='stonepath.dmi'
turf/grass
	icon='grass.dmi'
turf/bed
	icon='bed.dmi'
	verb
		Sleep()
			set src in oview(1)
			usr.Energy=usr.maxenergy
			usr<<"<B>You take a long nap.....ZZZZZZZ"
			sleep(200)
			usr<<"<B>You wake up"
turf/table
	icon='table.dmi'
	density=1
	verb
		Order_Meal()
			if(usr.Money >= 40)
				set src in oview(1)
				usr.Hunger=usr.maxhunger
				usr.Money-=40
				usr<<"<B>You order your meal and eat it."
			else
				usr <<"You need 40 gold"
obj/Tag_Online_Game
	icon='games.dmi'
	icon_state="tag"
	verb
		get()
			set src in oview(0)
			src.Move(usr)
			usr << "[usr.name] gets [src.name]."
		drop()
			src.Move(usr.loc)
			usr << "[usr.name] drops [src.name]."
obj/Computer
	icon='computer.dmi'
obj/sign
	icon='sign.dmi'
turf/chair
	icon='chair.dmi'
turf/beach
	icon='beach.dmi'
turf/water
	icon='Water.dmi'
	density=1
turf/water2
	icon='water2.dmi'
turf/town1
	icon='town 1.dmi'
	density=1
turf/town2
	icon='town 2.dmi'
	density=1
turf/grass2
	icon='grass2.dmi'
obj/Mango
	icon='Mango.dmi'
	sellamount=5
	verb
		get()
			set src in oview(0)
			src.Move(usr)
			usr << "[usr.name] gets [src.name]."
		drop()
			src.Move(usr.loc)
			usr << "[usr.name] drops [src.name]."
		eat()
			if(usr.Hunger >= 100)
				set src in usr
				usr.Hunger+=5
				usr<<"MMMMMMMM Mangoey!"
				del(src)
			else
				usr <<"You are full"
turf/Window
	icon='glasswalldown.dmi'
	density=1

obj/Beer
	icon='Beer.dmi'
	verb
		get()
			set src in oview(0)
			src.Move(usr)
			usr << "[usr.name] gets [src.name]."
		drop()
			src.Move(usr.loc)
			usr << "[usr.name] drops [src.name]."
		drink()
			set src in usr
			usr<<"*GULP**GULP* BURP ah a cold tall one!"
			del(src)
obj/sign
	icon='sign.dmi'
	density=1
obj/TV_Guide
	icon='TV.dmi'
	icon_state="TV Guide"
obj/table
	icon='table.dmi'
	density=1
obj/bed
	icon='bed.dmi'
obj/chair
	icon='chair.dmi'
obj/tree
	icon='tree.dmi'
	density=1
	verb
		Get_Wood()
			set src in oview(1)
			usr.Wood+=1
			usr<<"You get 1 piece of wood"
turf/road1
	icon='road1.dmi'
turf/road2
	icon='road 2.dmi'
turf/road3
	icon='road3.dmi'
turf/road4
	icon='road4.dmi'
turf/road5
	icon='road5.dmi'
turf/road6
	icon='road6.dmi'
turf/road7
	icon='road 7.dmi'
obj/StopSign
	icon='stopsign.dmi'
	density=1
turf/RedCarpet
	icon='redcarpet.dmi'
turf/BrickWall
	icon='brickwall.dmi'
	density=1
	opacity=1
obj/Seeds
	icon = 'farming.dmi'
obj/MoldyBread
	icon='Bread.dmi'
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
			usr<<"EWWWWWWWW MOLDY BREAD I AINT EATEN THIS"

obj/BottelofWine
	icon='Wine.dmi'
	verb
		get()
			set src in oview(0)
			src.Move(usr)
			usr << "[usr.name] gets [src.name]."
		drop()
			src.Move(usr.loc)
			usr << "[usr.name] drops [src.name]."
		drink()
			set src in usr
			usr<<"*GULP**GULP* tasty wine!"
			del(src)

obj/Bread
 icon='Bread.dmi'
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
			usr<<"Plain ol bread.....needs butter"
			usr.Hunger+=40
			del(src)
obj/Margarita
	icon='Margarita.dmi'
	verb
		get()
			set src in oview()
			src.Move(usr)
			usr << "[usr.name] gets [src.name]."
		drop()
			src.Move(usr.loc)
			usr << "[usr.name] drops [src.name]."
		drink()
			set src in usr
			usr<<"*GULP**GULP*Im fancy I drink Margaritas!"
			del(src)

obj/Cheese
	icon='cheese.dmi'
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
			usr.Hunger+=35
			usr<<"*AH!!*CHEW**CHEW* the power of cheese!"
			del(src)
obj/MangoCola
	icon='MangoCola.dmi'
	verb
		get()
			set src in oview(0)
			src.Move(usr)
			usr << "[usr.name] gets [src.name]."
		drop()
			src.Move(usr.loc)
			usr << "[usr.name] drops [src.name]."
		drink()
			set src in usr
			usr<<"AH!*GULP**GULP* the joy of MANGOS! "
			del(src)
turf/woodwall
	icon='woodwall.dmi'
	density=1
	opacity=1
turf/woodfloor
	icon='woodfloor.dmi'
turf/tree
	icon='tree.dmi'
	density=1
	verb
		Get_Wood()
			set src in oview(1)
			usr.Wood+=1
			usr<<"You get 1 piece of wood"
turf/bar
	icon='bar.dmi'
	density=1
turf/bed
	icon='bed.dmi'
obj/bed
	icon='bed.dmi'
	verb
		Sleepy()
			set src in oview(1)
			usr.Energy=usr.maxenergy
			usr<<"<B>You take a long nap.....ZZZZZZZ"
			sleep(100)
turf/Grocery_Store
	icon = 'pc.dmi'
	verb
		Sell(var/obj/obj in usr)
			set src in view(2)
			switch(alert(usr,"Do you wanna sell [obj] for [obj.sellamount] Gold?"," ","Yes","No"))
				if("Yes")
					usr.Money += obj.sellamount
					del obj
				if("No")
					usr <<"Fine."
		Buy()
			set src in view(2)
			switch(input("What do you wanna buy?","Buying" )in list("Bread","Cheese","Mango","Mango Cola","Nothing"))
				if("Bread")
					if(usr.Money >= 15)
						usr <<"You buy some bread"
						new/obj/Bread(usr)
						usr.Money -= 15
					else
						usr <<"You need 15 gold"
				if("Cheese")
					if(usr.Money >= 15)
						usr <<"You buy some cheese"
						new/obj/Cheese(usr)
						usr.Money -= 15
					else
						usr <<"You need 15 Money"
						usr <<"Fine."
				if("Mango")
					if(usr.Money >= 10)
						usr <<"You buy a mango"
						new/obj/Mango(usr)
						usr.Money -= 10
					else
						usr <<"You need 10 Money"
						usr <<"Fine."
				if("Mango Cola")
					if(usr.Money >= 5)
						usr <<"You buy a Mango Cola"
						new/obj/MangoCola(usr)
						usr.Money -= 5
					else
						usr <<"You need 5 Money"
						usr <<"Fine."
				if("nothing")
					..()
turf/Woodseller
	icon = 'pc.dmi'
	verb
		Buy()
			set src in view(2)
			switch(input("What do you wanna buy?","Buying" )in list("1 Wood","10 Wood","100 Wood","1,000 Wood","10,000 Wood","Nothing"))
				if("1 Wood")
					if(usr.Money >= 1)
						usr <<"You buy 1 piece of wood"
						usr.Wood += 1
						usr.Money -= 1
					else
						usr <<"You need 1 gold"
				if("10 Wood")
					if(usr.Money >= 10)
						usr <<"You buy 10 pieces of wood"
						usr.Wood += 10
						usr.Money -= 10
					else
						usr <<"You need 10 Money"
						usr <<"Fine."
				if("100 Wood")
					if(usr.Money >= 90)
						usr <<"You buy 100 pieces of wood"
						usr.Wood += 100
						usr.Money -= 90
					else
						usr <<"You need 90 Money"
						usr <<"Fine."
				if("1,000 Wood")
					if(usr.Money >= 900)
						usr <<"You buy 1,000 pieces of wood"
						usr.Wood += 1000
						usr.Money -= 900
					else
						usr <<"You need 900 Money"
						usr <<"Fine."
				if("10,000 Wood")
					if(usr.Money >= 9000)
						usr <<"You buy 10,000 pieces of wood"
						usr.Wood += 10000
						usr.Money -= 9000
					else
						usr <<"You need 9,000 Money"
						usr <<"Fine."
				if("nothing")
					..()
mob
	Login()  //built in proc
		var/saveingsellect = input("Character Login")in list("New Charicter","Load Charicter","Delete Charicter","Exit")//simple way of calling a list
		switch(saveingsellect)//switch it so that you can see if its new old delete or exit
			if("New Charicter")//if new...
				usr.name = input("Your name?")as text//make them able too choose there name
				//after this do your codeing if you want like icon and such
				var/characterselect = input("What job do you want?","Job Selection",) in list ("Carpender","Farmer","Bartender")
				if(characterselect=="Carpender")
					src.Job="Carpender"
					usr.icon='player.dmi'
					usr.icon_state="player1"
				if(characterselect=="Farmer")
					src.Job="Farmer"
					usr.icon='player.dmi'
					usr.icon_state="player1"
				if(characterselect=="Bartender")
					src.Job="Bartender"
					usr.icon='player.dmi'
					usr.icon_state="player1"
			if("Load Charicter")
				if(fexists("players/[src.ckey].sav"))//this checks if theres a player save file
					var/savefile/F = new("players/[src.ckey].sav")//this defines the F as a save file in the players directory
					F["name"] >> name//this checks the savefiles var = name and it outputs it to the character. your going to want to add another one of these for each var
					F["X"] >> src.x//this outputs the X var which we will put into the F later on
					F["Y"] >> src.y//same as X
					F["Z"] >> src.z//same as X/Y
					F["Money"] >> src.Money
					F["Job"] >> src.Job
				else
					usr.Login()//if there is no save file bring themb ack to the begining
			if("Delete Charicter")
				if(fexists("players/[src.ckey].sav"))//check if theres a save file
					var/savefile/F = new("players/[src.ckey].sav")//define the savefile
					del(F)//delete the save file
			if("Exit")
				del(usr)//Make the user logout
		world<<"<B>[usr] has joined!" //alerting players that you have joined.mob
		usr.loc = locate(118,101,1)
		src.InSlotMachine = 0
		src.SlotMachine = 0
		src.Death()
mob/verb
	Save()
		var/savefile/F = new("players/[src.ckey].sav")//define savefile
		F["name"] << name//input the users name into the savefile
		F["X"] << src.x//okay so heres where the x/y/zs come in this just saves the users current locatin..pretty simple ;)
		F["Y"] << src.y
		F["Z"] << src.z
		F["Money"] << src.Money
		F["Job"] << src.Job
		usr <<"<B>You save your game"
mob/Login()
	if(src.key=="Vessol")//Change the key to your key. To recieve Owner commands.
		src.verbs+=typesof(/mob/GM/verb)
		src.verbs+=typesof(/mob/admin/verb)
		src.admin=1
	if(src.key=="Ryan_FS")//Change the key to your key. To recieve Owner commands.
		src.verbs+=typesof(/mob/GM/verb)
		src.verbs+=typesof(/mob/admin/verb)
		src.admin=1
	if(src.key=="Encarnizar")//Change the key to your key. To recieve Owner commands.
		src.verbs+=typesof(/mob/GM/verb)
		src.verbs+=typesof(/mob/admin/verb)
		src.admin=1
	if(src.key=="Krindil")//Change the key to your key. To recieve Owner commands.
		src.verbs+=typesof(/mob/GM/verb)
		src.verbs+=typesof(/mob/admin/verb)
		src.admin=1
	if(ban.Find(src.client.address))
		src << "You are banned."
		del src
	if(src.admin)src.verbs+=typesof(/mob/admin/verb)
	..()
mob
	GM/verb
		Reboot(){set category="Admin";Announcement("OH MY GOD ITS THE END OF THE WORLD!!!!!!!!!!!!!!!! THE WORLD IS COMING TO AN END! Actuly the world is rebooting in 10 seconds :)");sleep(100);world.Reboot()}
		UnBan()
			set category="Admin"
			var/check_letter=1
			banlist+="Cancel"//Adds Cancel to the ban list.
			var/T=input("Which address would you like to unban?")in banlist
			if(T=="Cancel"){return}
			usr<<"You Unbanned [T]."
			var/banip
			start:
			if(copytext(T,check_letter,check_letter+1)=="-")goto unban
			else{banip+=copytext(T,check_letter,check_letter+1);check_letter+=1;goto start}
			unban:
			ban.Remove(banip)
		Ban(mob/M in world)
			set category="Admin"
			set desc="Who do you wish to IP / Key ban?"
			var/list/peoples
			if(M.client)peoples+=M
			ban+=M.client.address
			M<<"You have been ban."
			world<<"[usr] Ip / Key ban [M]!"
			banlist+="[M.client.address]-[M.key]"
			del M
		Add_Perm_Admin(mob/M as mob in world)
			set category="Admin";set desc="Who do you wish to make an admin?"
			if(M.admin==1){usr<<"There already admin.";return}
			else
				world<<"<B><I>[M] was blessed with Administrative status by [usr]."
				M.verbs+=typesof(/mob/admin/verb)
				M.admin=1
		Remove_Perm_Admin(mob/M as mob in world){
			set category="Admin";set desc="Who's Admin do you wish to remove?";
			world<<"<B><I>[M] was stripped of his Administrative status by [usr].";
			M.verbs-=typesof(/mob/admin/verb);
			M.admin=0}
		Announcement(message as message){set category = "Admin";
			world << "<font color=#607B8B><center>--------------------------\
			------------------------------\
			<b><font color=#607B8B><center>Announcement:</b><font color=#607B8B><center>[message]\
			<font color=#607B8B><center>--------------------------\
			------------------------------"}
	admin/verb
		Create(O as null|anything in typesof(/obj,/mob)){set category = "Admin";
			set desc="Create an Object, Mob, or Turf.";
			if(!O)return;var/T = new O(usr.loc);
			world.log<<"<font color=#607B8B>[usr] created a [T:name].";
			view() << "With afew swift movements from [usr]'s hands, a [T:name] appeared."}
		Boot(mob/M in world)
			set category = "Admin"
			set desc = "Who do you wish to boot? (Note: you can not boot yourself.)"
			if(M == usr){usr << "Can't boot yourself."}
			else{Announcement("[usr] Booted [M].");world.log<<"<font color=#607B8B>[usr] booted [M] from the game.";M.Logout()}
		Edit(obj/O as obj|mob|turf|area in view())
			set category = "Admin"
			set desc="You can edit a targets variables."
			var/variable=input("Which var do you wish to edit.","Var") in O.vars,GH=O.vars[variable]
			if(isnull(GH)){usr << "Error"}
			else if(isnum(GH)){usr << "Variable appears to be a Number.";default = "Number"}
			else if(istext(GH)){usr << "Variable appears to be Text.";default = "Text"}
			else if(isicon(GH)){usr << "Variable appears to be a Icon.";GH = "\icon[GH]";default = "icon"}
			else if(istype(GH,/atom) || istype(GH,/datum)){usr << "Variable appears to be <b>TYPE</b>.";default = "type"}
			else if(istype(GH,/list)){usr << "Variable appears to be <b>LIST</b>.";default = "cancel"}
			else if(istype(GH,/client)){usr << "Variable appears to be <b>CLIENT</b>.";default = "cancel"}
			else{usr << "Variable appears to be <b>FILE</b>.";default = "file"}
			usr << "Variable Contains The Following: [GH]"
			switch(input("What Kind of variable?")in list("Text","Number","Icon","File","-= Cancel =-"))
				if("-= Cancel =-"){return}
				if("Text"){O.vars[variable] = input("Enter new text:","Text",\O.vars[variable]) as text}
				if("Number"){O.vars[variable] = input("Enter new number:","Num",\O.vars[variable]) as num}
				if("File"){O.vars[variable] = input("Pick file:","File",O.vars[variable]) \as file}
				if("Icon"){O.vars[variable] = input("Pick icon:","Icon",O.vars[variable]) \as icon}
		Teleport(mob/M in world){set category="Admin";set desc="Who do you wish to teleport to?";usr.loc=M.loc;world.log<<"<font color=#607B8B>[usr] teleported to [M].";view()<<"<I>[usr] appeared in a flash."}
		Summon(mob/M in world){set category="Admin";set desc="Who do you wish to summon?";M.loc=usr.loc;world.log<<"<font color=#607B8B>[usr] summoned [M].";view()<<"<I>[usr] summoned [M]."}
		Admin_List(){set category = "Admin";usr<<"Online Admins -";for(var/mob/M in world)if(M.admin==1){usr<<"[M]"}}
		Announcement(message as message){set category = "Admin";
			world << "<font color=#607B8B><center>--------------------------\
			------------------------------\
			<b><font color=#607B8B><center>[usr] Announces:</b><font color=#607B8B><center>[message]\
			<font color=#607B8B><center>--------------------------\
			------------------------------"}
world
	New()
		world.log<<"<font color=#607B8B>World started up on: [time2text(world.realtime)]"
		..()
	Del()
		world.log<<"<font color=#607B8B>World shutdown on: [time2text(world.realtime)]"
		..()
var/list{Admins=list();ban=list();banlist=list()}
mob/var{admin=0;default}

mob
  Logout()
    world<<"<B>[src] has logged out!"
    del(src)
    ..()
















