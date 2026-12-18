obj
	Casino
		SlotMachine//Easy slot machine. Gives less money and takes less money to use
			name = "Slot Machine"
			icon = 'Casino.dmi'
			density = 1
			Money = 20000//Starts with 5000
			SlotMachine = 0
			verb
				Pull()//Use the slot machine
					set category = "Gamble"
					set src in oview(1)
					if(usr.InSlotMachine == 0)//InSlotMachine is different from SlotMachine, InSlotMachine is for the current user and InSlotMachine is for anyone using the current slot machine
						usr.InSlotMachine = 1
						if(usr.SlotMachine == 1)
							usr << "<font size = -6><font color = blue>Already using a slot machine!"
						if(src.SlotMachine == 1)//If the slot machine is being used by someone else, you can not use it
							usr << "<font size = -6><font color = blue>Somebody is already using this machine!"
						if(usr.SlotMachine == 0 & src.SlotMachine == 0)
							switch(input("This machine currently has [src.Money] Money left. Would you like to play for 50 Money?","Slot Machine") in list ("Yes","No"))
								if("Yes")
									usr.SlotMachine = 1
									src.SlotMachine = 1
									if(usr.Money < 50)
										usr << "<font size = -6><font color = blue>Not enough Money!"
									if(usr.Money >= 50)
										usr.Money -= 50//Takes money from player
										src.Money += 50//Gives money to machine
										src.icon_state = "EasySlotMachinePull"
										sleep(50)//Does a animation for 5 seconds
										src.icon_state = "EasySlotMachine"
										var/Slot1 = rand(1,3)//Next three lines randomly pick a number for the each slot from 1 to 3
										var/Slot2 = rand(1,3)
										var/Slot3 = rand(1,3)
										if(Slot1 == 1 & Slot2 == 1 & Slot3 == 1)//These can be changed how you wish, but these check to see if you win, and give what you won if the machine has it
											if(src.Money < 100)
												usr << "<font size = -6><font color = blue>The machine does not have enough Money to give you!"
											if(src.Money >= 100)
												usr.Money += 100
												src.Money -= 50
												usr << "<font size = -6><font color = blue>You got [Slot1]-[Slot2]-[Slot3] and receive 100 Money!"
										if(Slot1 == 2 & Slot2 == 2 & Slot3 == 2)
											if(src.Money < 200)
												usr << "<font size = -6><font color = blue>The machine does not have enough Money to give you!"
											if(src.Money >= 200)
												usr.Money += 200
												src.Money -= 50
												usr << "<font size = -6><font color = blue>You got [Slot1]-[Slot2]-[Slot3] and receive 200 Money!"
										if(Slot1 == 3 & Slot2 == 3 & Slot3 == 3)
											if(src.Money <= 0)
												usr << "<font size = -6><font color = blue>You hit the jackpot, but the machine does not have any Money to give you!"
											if(src.Money > 1000)
												src.icon_state = "EasySlotMachineJackPot"
												usr << "<font size = -6><font color = blue>[Slot1]-[Slot2]-[Slot3] YOU HIT THE JACKPOT!! You receive 1000 Money!"
												usr.Money += src.Money
												sleep(50)
												src.icon_state = "EasySlotMachine"
										if(Slot1 == Slot2 & Slot1 <> Slot3 & Slot2 <> Slot3)
											if(src.Money < 50)
												usr << "<font size = -6><font color = blue>The machine does not have enough Money to give you!"
											if(src.Money >= 75)
												usr.Money += 75
												src.Money -= 75
												usr << "<font size = -6><font color = blue>You got [Slot1]-[Slot2]-[Slot3] and receive 75 Money!"
										if(Slot1 == Slot3 & Slot1 <> Slot2 & Slot2 <> Slot3)
											if(src.Money < 0)
												usr << "<font size = -6><font color = blue>The machine does not have enough Money to give you!"
											if(src.Money >= 0)
												usr.Money += 0
												src.Money -= 50
												usr << "<font size = -6><font color = blue>You got [Slot1]-[Slot2]-[Slot3]. Sorry but you dont win anything!"
										if(Slot2 == Slot3 & Slot1 <> Slot3 & Slot1 <> Slot2)
											if(src.Money < 75)
												usr << "<font size = -6><font color = blue>The machine does not have enough Money to give you!"
											if(src.Money >= 75)
												usr.Money += 75
												src.Money -= 50
												usr << "<font size = -6><font color = blue>You got [Slot1]-[Slot2]-[Slot3] and receive 75 Money!"
										if(Slot1 <> Slot2 & Slot1 <> Slot3 & Slot2 <> Slot3)
											usr << "<font size = -6><font color = blue>You got [Slot1]-[Slot2]-[Slot3]. Sorry but you dont win anything!"
										usr.SlotMachine = 0
										src.SlotMachine = 0
					if(src.Money <= 0)//Checks to see if the machine is out of money
						src.Money = 5000//Resets machine
					usr.InSlotMachine = 0
