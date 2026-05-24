meme_dict = {"CRINGE": "Something exceptionally weird or embarrasing",
             "LOL": "A common response to something funny", 
             "LMAO" : "Quite uncommon, but is an enhanced version of LOL",
             "EMOTIONAL DAMAGE" : "Steven He dads' signature meme, quite funny!" }
x = 1
while x < 6:
    word = input("Type in a meme that you don't understand (Make sure it's in capital letters, if you want to exit, Type in EXIT)").upper()
    if word in meme_dict.keys():
        print(meme_dict[word])
        print()
    elif word == "EXIT":
        print("Aborting!")
        break
    else:
        print("Word not found, Looks like it's not in the database")
        print()
    x = x + 1
        
        
