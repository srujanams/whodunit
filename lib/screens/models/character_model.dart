import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

String status = "Dead";

class User extends Equatable {

  final String imageUrl;
  final String name;
  final String status;
  final String background;
  final String accusation;
  final String reason;
  final List<dynamic> personality;
  final String poem;
  final String mannerOfDeath;

  const User({

    required this.imageUrl,
    required this.name,
    required this.status,
    required this.background,
    required this.accusation,
    required this.reason,
    required this.personality,
    required this.poem,
    required this.mannerOfDeath,
  });

  @override
  List<Object?> get props => [
    imageUrl,
    name,
    status,
    background,
    accusation,
    reason,
    personality,
    poem,
    mannerOfDeath,
  ];

  static User fromSnapshot(DocumentSnapshot snap) {
    User user = User(

      imageUrl: snap['imageUrl'],
      name: snap['name'],
      status: snap['status'],
      background: snap['background'],
      accusation: snap['accusation'],
      reason: snap['reason'],
      personality: snap['personality'],
      poem: snap['poem'],
      mannerOfDeath: snap['mannerOfDeath'],
    );
    return user;
  }

  Map<String, dynamic> toMap() {
    return {
      'imageUrl': imageUrl,
      'name': name,
      'status': status,
      'background': background,
      'accusation': accusation,
      'reason': reason,
      'personality': personality,
      'poem': poem,
      'mannerOfDeath': mannerOfDeath,

    };
  }

  User copyWith({
    String? imageUrl,
    String? name,
    String? status,
    String? background,
    String? accusation,
    String? reason,
    List<dynamic>? personality,
    String? poem,
    String? mannerOfDeath,
  }) {
    return User(
      imageUrl: imageUrl ?? this.imageUrl,
      name: name ?? this.name,
      status: status ?? this.status,
      background: background ?? this.background,
      accusation: accusation ?? this.accusation,
      reason: reason ?? this.reason,
      personality: personality ?? this.personality,
      poem: poem ?? this.poem,
      mannerOfDeath: mannerOfDeath ?? this.mannerOfDeath,

    );
  }

  static List<User> users = [
    // 0
    const User(
      imageUrl: ('lib/images/character_portraits/AnthonyMarston_DEAD.png') ,
      name: 'Anthony "Tony" James Marston',
      status: 'Dead',
      mannerOfDeath: 'Chokes to death after drinking cyanide-laced whisky',
      background: 'A wealthy and carefree young man known for his reckless behavior.',
      accusation: ' Struck and killed two young children while recklessly speeding.',
      reason: '“Got a wire. From a pal of mine. Badger Berkeley. Surprised me at the time because I had an idea the old horse had gone to Norway. Told me to roll up here.”',
      poem: "Ten little Soldier Boys went out to dine;\nOne choked his little self and then there were nine.",
      personality: ['Confident', 'Impulsive', 'Indifferent to Consequences'],
    ),

    // 1
    const User(
      imageUrl: ('lib/images/character_portraits/EthelRogers_DEAD.png'),
      name: 'Ethel Rogers',
      status: 'Dead',
      mannerOfDeath: 'Found dead in her sleep after a night of fear and tension.',
      background: 'A timid and reserved housekeeper with a nervous disposition. Married to Thomas Rogers. ',
      accusation: 'Accomplice to the death of her former employer, Jennifer Brady.',
      reason: '“My wife and I were engaged by letter, through an agency. The Regina Agency in Plymouth. We were to arrive on a certain day. We did. Everything was in order here. Plenty of food in stock and everything very nice. Just needed dusting and that.”',
      poem: "Nine little Soldier Boys sat up very late;\nOne overslept himself and then there were eight.",
      personality: ['Submissive', 'Guilt-ridden', 'Easily influenced by her husband'],
    ),

    // 2
    const User(
      imageUrl: ('lib/images/character_portraits/GeneralJohnGordonMacarthur_DEAD.png'),
      name: 'General John Gordon Macarthur ',
      status: 'Dead',
      mannerOfDeath: 'Killed by a heavy blow to the head',
      background: 'Retired army officer. He lived in East Devon just on the border to Dorset.',
      accusation: 'Discovered that his wife was having an affair with an officer under his command, then sent the man on a mission to almost certain death.',
      reason: '“Got a letter—from this fellow Owen—mentioned some old pals of mine who were to be here—hoped I’d excuse informal invitation.”',
      poem: "Eight little Soldier Boys travelling in Devon;\nOne said he'd stay there and then there were seven.",
      personality: ['Authoritative', 'Proud', 'Struggling with wartime guilt'],
    ),

    // 3
    const User(
      imageUrl: ('lib/images/character_portraits/ThomasRogers.png'),
      name: 'Thomas Rogers' ,
      status: 'Alive', //change
      mannerOfDeath: 'Killed with an axe while chopping wood',
      background: 'The stoic and loyal butler. Married to Ethel Rogers.' ,
      accusation: 'Accomplice to the death of his former employer, Jennifer Brady.',
      reason: '“My wife and I were engaged by letter, through an agency. The Regina Agency in Plymouth. We were to arrive on a certain day. We did. Everything was in order here. Plenty of food in stock and everything very nice. Just needed dusting and that.”' ,
      poem: 'Seven little Soldier Boys chopping up sticks;\nOne chopped himself in halves and then there were six.' ,
      personality: ['Stoic', 'Reserved', 'Obedient'] ,
    ),

    // 4
    const User(
      imageUrl:('lib/images/character_portraits/EmilyBrent.png'),
      name: 'Emily Caroline Brent',
      status: 'Alive', //change,
      mannerOfDeath: ' Injected with cyanide after drinking chloral-laced coffee.' ,
      background: 'a 65 year old stern and religious woman. Her father had been a Colonel, of the old school. She was the niece of Tom Brent, and a friend of Elsie MacPherson.',
      accusation: 'Dismissed her teenage maid for becoming pregnant out of wedlock, this causing the maid to drown herself.' ,
      reason: '“I received a letter with a signature that was not very easy to read. It purported to be from a woman I had met at a certain summer resort two or three years ago. I took the name to be either Ogden or Oliver. I am acquainted with a Mrs. Oliver and also with a Miss Ogden. I am quite certain that I have never met, or become friendly with any one of the name of Owen.”' ,
      poem: 'Six little Soldier Boys playing with a hive;\nA bumblebee stung one and then there were five.',
      personality: ['Rigid in her beliefs', 'Morally righteous', 'Unyielding'] ,
    ),

    // 5
    const User(
      imageUrl:('lib/images/character_portraits/JudgeJusticeWargrave.png'),
      name: 'Justice Lawrence John Wargrave',
      status: 'Alive', //change
      mannerOfDeath: ' Gunshot wound to the head, while dressed as a judge.' ,
      background: 'A retired judge known for his impartiality and analytical mind. A friend of Lady Culmington.',
      accusation: 'Manipulated a trial to convict an innocent man, leading to the man\'s execution.' ,
      reason: '“Dearest Lawrence … such years since I heard anything of you … must come to Soldier Island … the most enchanting place … so much to talk over … old days … communion with nature … bask in sunshine …12.40 from Paddington … meet you at Oakbridge …- Constance Culmington”',
      poem: 'Five little Soldier Boys going in for law;\nOne got in Chancery and then there were four.' ,
      personality: ['Authoritative', 'Keen on justice', 'Seemingly impartial'] ,
    ),

    // 6
    const User(
      imageUrl: ('lib/images/character_portraits/DrEdwardGeorgeArmstrong.png'),
      name: 'Dr. Edward George Armstrong ' ,
      status: 'Alive', //change
      mannerOfDeath: ' Drowns after being pushed off a cliff into the sea.' ,
      background: 'A successful surgeon with a practice in Harley Street.',
      accusation: 'Operated on a patient while drunk, resulting in her death.',
      reason: '“I was called in professionally. A colleague of mine was mentioned in the letter.”',
      poem: 'Four little Soldier Boys going out to sea;\nA red herring swallowed one and then there were three.',
      personality: ['Professional', 'Guilt-ridden', 'Battling alcoholism'] ,
    ),

    // 7
    const User(
      imageUrl: ('lib/images/character_portraits/WilliamHenryBlore.png'),
      name: 'William Henry Blore ',
      status: 'Alive' , //change
      mannerOfDeath: 'Crushed to death by a marble bear-shaped clock statue.',
      background: 'A former police inspector turned private investigator.',
      accusation: 'Gave false testimony that led to the wrongful conviction and death of an innocent man.',
      reason: '“I’m an ex-CID man. I run a detective agency in Plymouth. I was put on this job by this man Owen. Enclosed a handsome money order for expenses and instructed me as to what he wanted done. I was to join the house party, posing as a guest. I was given all your names. I was to watch you all.”' ,
      poem: 'Three little Soldier Boys walking in the zoo;\nA big bear hugged one and then there were two.' ,
      personality: ['Observant', 'Cunning', 'Secretive'],
    ),

    // 8
    const User(
      imageUrl: ('lib/images/character_portraits/PhilipLombard.png'),
      name: 'Philip Lombard' ,
      status: 'Alive', //change
      mannerOfDeath: 'Shot dead by Vera Claythorne on the beach with his own revolver.',
      background: ' A resourceful and mercenary adventurer.',
      accusation: 'As a soldier of Fortune/mercenary, stole food from a group of East African tribesmen he was working with, then left them to die.',
      reason: '“Invitation, mention of mutual friends. I fell for it all right. ”' ,
      poem: 'Two little Soldier Boys sitting in the sun;\nOne got frizzled up and then there was one.' ,
      personality: ['Detached', 'Pragmatic','Self-interested'],
    ),

    // 9
    const User(
      imageUrl:('lib/images/character_portraits/VeraClaythorne.png'),
      name: 'Vera Elizabeth Claythorne',
      status: 'Alive' , //change
      mannerOfDeath: 'Hangs herself in a fit of madness and despair.' ,
      background: 'A one-time governess turned girl\'s school sports mistress.' ,
      accusation: 'Deliberately drowned her young charge, Cyril Hamilton, so that his uncle could inherit the family estate and marry her.' ,
      reason: '“I got this letter from the Skilled Women\'s Agency. Seems they recommended me to a certain Ms. Una Nancy Owen. Yes, they know her personally, or so they claim. Anyway, she offered me a job, and the pay was too good to pass up. So, here I am. She said I\'d be met at Oakbridge station on August 8th. Sent me some cash for expenses too.”',
      poem: 'One little Soldier Boy left all alone;\nHe went out and hanged himself and then there were none.' ,
      personality: ['Poised', 'Intelligent', 'Haunted by guilt'],
    ),




    // 10
    const User(
      imageUrl: ('lib/images/character_portraits/ThomasRogers_DEAD.png'),
      name: 'Thomas Rogers' ,
      status: 'Dead', //change
      mannerOfDeath: 'Killed with an axe while chopping wood',
      background: 'The stoic and loyal butler. Married to Ethel Rogers.' ,
      accusation: 'Accomplice to the death of his former employer, Jennifer Brady.',
      reason: '“My wife and I were engaged by letter, through an agency. The Regina Agency in Plymouth. We were to arrive on a certain day. We did. Everything was in order here. Plenty of food in stock and everything very nice. Just needed dusting and that.”' ,
      poem: 'Seven little Soldier Boys chopping up sticks;\nOne chopped himself in halves and then there were six.' ,
      personality: ['Stoic', 'Reserved', 'Obedient'] ,
    ),

    // 11
    const User(
      imageUrl:('lib/images/character_portraits/EmilyBrent_DEAD.png'),
      name: 'Emily Caroline Brent',
      status: 'Dead', //change,
      mannerOfDeath: ' Injected with cyanide after drinking chloral-laced coffee.' ,
      background: 'a 65 year old stern and religious woman. Her father had been a Colonel, of the old school. She was the niece of Tom Brent, and a friend of Elsie MacPherson.',
      accusation: 'Dismissed her teenage maid for becoming pregnant out of wedlock, this causing the maid to drown herself.' ,
      reason: '“I received a letter with a signature that was not very easy to read. It purported to be from a woman I had met at a certain summer resort two or three years ago. I took the name to be either Ogden or Oliver. I am acquainted with a Mrs. Oliver and also with a Miss Ogden. I am quite certain that I have never met, or become friendly with any one of the name of Owen.”' ,
      poem: 'Six little Soldier Boys playing with a hive;\nA bumblebee stung one and then there were five.',
      personality: ['Rigid in her beliefs', 'Morally righteous', 'Unyielding'] ,
    ),

    // 12
    const User(
      imageUrl:('lib/images/character_portraits/JudgeJusticeWargrave_DEAD.png'),
      name: 'Justice Lawrence John Wargrave',
      status: 'Dead', //change
      mannerOfDeath: ' Gunshot wound to the head, while dressed as a judge.' ,
      background: 'A retired judge known for his impartiality and analytical mind. A friend of Lady Culmington.',
      accusation: 'Manipulated a trial to convict an innocent man, leading to the man\'s execution.' ,
      reason: '“Dearest Lawrence … such years since I heard anything of you … must come to Soldier Island … the most enchanting place … so much to talk over … old days … communion with nature … bask in sunshine …12.40 from Paddington … meet you at Oakbridge …- Constance Culmington”',
      poem: 'Five little Soldier Boys going in for law;\nOne got in Chancery and then there were four.' ,
      personality: ['Authoritative', 'Keen on justice', 'Seemingly impartial'] ,
    ),

    // 13
    const User(
      imageUrl: ('lib/images/character_portraits/DrEdwardGeorgeArmstrong_DEAD.png'),
      name: 'Dr. Edward George Armstrong ' ,
      status: 'Dead', //change
      mannerOfDeath: ' Drowns after being pushed off a cliff into the sea.' ,
      background: 'A successful surgeon with a practice in Harley Street.',
      accusation: 'Operated on a patient while drunk, resulting in her death.',
      reason: '“I was called in professionally. A colleague of mine was mentioned in the letter.”',
      poem: 'Four little Soldier Boys going out to sea;\nA red herring swallowed one and then there were three.',
      personality: ['Professional', 'Guilt-ridden', 'Battling alcoholism'] ,
    ),

    // 14
    const User(
      imageUrl: ('lib/images/character_portraits/WilliamHenryBlore_DEAD.png'),
      name: 'William Henry Blore ',
      status: 'Dead' , //change
      mannerOfDeath: 'Crushed to death by a marble bear-shaped clock statue.',
      background: 'A former police inspector turned private investigator.',
      accusation: 'Gave false testimony that led to the wrongful conviction and death of an innocent man.',
      reason: '“I’m an ex-CID man. I run a detective agency in Plymouth. I was put on this job by this man Owen. Enclosed a handsome money order for expenses and instructed me as to what he wanted done. I was to join the house party, posing as a guest. I was given all your names. I was to watch you all.”' ,
      poem: 'Three little Soldier Boys walking in the zoo;\nA big bear hugged one and then there were two.' ,
      personality: ['Observant', 'Cunning', 'Secretive'],
    ),

    // 15
    const User(
      imageUrl: ('lib/images/character_portraits/User_Inspector_female.png'),
      name: 'Philip Lombard' ,
      status: 'Dead', //change
      mannerOfDeath: 'Shot dead by Vera Claythorne on the beach with his own revolver.',
      background: ' A resourceful and mercenary adventurer.',
      accusation: 'As a soldier of Fortune/mercenary, stole food from a group of East African tribesmen he was working with, then left them to die.',
      reason: '“Invitation, mention of mutual friends. I fell for it all right. ”' ,
      poem: 'Two little Soldier Boys sitting in the sun;\nOne got frizzled up and then there was one.' ,
      personality: ['Detached', 'Pragmatic','Self-interested'],
    ),

    // 16
    const User(
      imageUrl:('lib/images/character_portraits/User_Inspector_female.png'),
      name: 'Vera Elizabeth Claythorne',
      status: 'Dead' , //change
      mannerOfDeath: 'Hangs herself in a fit of madness and despair.' ,
      background: 'A one-time governess turned girl\'s school sports mistress.' ,
      accusation: 'Deliberately drowned her young charge, Cyril Hamilton, so that his uncle could inherit the family estate and marry her.' ,
      reason: '“I got this letter from the Skilled Women\'s Agency. Seems they recommended me to a certain Ms. Una Nancy Owen. Yes, they know her personally, or so they claim. Anyway, she offered me a job, and the pay was too good to pass up. So, here I am. She said I\'d be met at Oakbridge station on August 8th. Sent me some cash for expenses too.”',
      poem: 'One little Soldier Boy left all alone;\nHe went out and hanged himself and then there were none.' ,
      personality: ['Poised', 'Intelligent', 'Haunted by guilt'],
    ),

  ];
}
