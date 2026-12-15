enum LandingLanguage {
  en('English', 'Language', 'Coming soon on', [
    (
      heading: 'The social network where your pet has a circle of their own.',
      body: 'MateBlue is the app where pets and their humans share everyday life. Create a profile for your pet, post photos, share their adventures and discover other furry friends nearby. Connect with compatible pets so your dog can find their own group of friends, arrange meetups in parks and turn walks into time spent together. Share, meet and connect. Here, every pet can find their pack.',
    ),
    (
      heading: 'Even better when you connect with those who need it most.',
      body: 'On MateBlue you can also discover local animal welfare groups. Follow their stories, meet cats and dogs looking for foster or adoptive homes, and find ways to help with feeding shifts or safely catching animals. A pet social network with a purpose. Have fun with your own pets and change the lives of those who still have no one.',
    ),
  ]),
  es('Español', 'Idioma', 'Muy pronto disponible para', [
    (
      heading: 'La red social donde tu mascota también tiene su círculo.',
      body: 'MateBlue es la app donde las mascotas y sus humanos comparten su día a día: crea el perfil de tu mascota, sube sus fotos, cuenta sus aventuras y descubre a otros peludos de tu zona. Haz conexiones entre mascotas compatibles para que tu perro tenga su grupo de amigos, organiza quedadas en parques y convierte los paseos en momentos compartidos. Compartir, conocer y conectar: aquí cada patita encuentra a su manada.',
    ),
    (
      heading: 'Y cuando la conexión es con quien más lo necesita, aún mejor.',
      body: 'En MateBlue también descubres las asociaciones de animales cercanas: sigue sus historias, conoce a los gatos y perros que buscan acogida o adopción, encuentra cómo echar una mano con turnos de alimentación o capturas. Una red social de mascotas con propósito: diviértete con los tuyos y cambia la vida de los que todavía no tienen a nadie.',
    ),
  ]),
  ca('Català', 'Llengua', 'Molt aviat disponible per a', [
    (
      heading: 'La xarxa social on la teva mascota també té el seu cercle.',
      body: 'MateBlue és l’app on les mascotes i els seus humans comparteixen el dia a dia: crea el perfil de la teva mascota, penja’n fotos, explica les seves aventures i descobreix altres peluts de la teva zona. Connecta amb mascotes compatibles perquè el teu gos tingui el seu grup d’amics, organitza trobades als parcs i converteix les passejades en moments compartits. Comparteix, coneix i connecta: aquí cada poteta troba la seva colla.',
    ),
    (
      heading: 'I quan connectes amb qui més ho necessita, encara millor.',
      body: 'A MateBlue també pots descobrir les associacions de protecció animal de prop teu: segueix-ne les històries, coneix els gats i gossos que busquen una llar d’acollida o d’adopció i descobreix com donar un cop de mà amb torns d’alimentació o captures. Una xarxa social de mascotes amb propòsit: passa-t’ho bé amb els teus i canvia la vida dels que encara no tenen ningú.',
    ),
  ]),
  fr('Français', 'Langue', 'Bientôt disponible sur', [
    (
      heading: 'Le réseau social où votre animal a aussi son cercle d’amis.',
      body: 'MateBlue est l’application où les animaux et leurs humains partagent leur quotidien. Créez le profil de votre animal, publiez ses photos, racontez ses aventures et découvrez d’autres compagnons à quatre pattes près de chez vous. Trouvez des animaux qui s’entendent bien avec le vôtre pour que votre chien se fasse des amis, organisez des rencontres au parc et partagez vos promenades. Partagez, faites des rencontres et créez des liens : ici, chaque petite patte trouve sa bande.',
    ),
    (
      heading: 'Et quand on crée des liens avec ceux qui en ont le plus besoin, c’est encore mieux.',
      body: 'Sur MateBlue, découvrez aussi les associations de protection animale près de chez vous. Suivez leurs histoires, rencontrez les chats et les chiens qui cherchent une famille d’accueil ou d’adoption, et découvrez comment aider en participant aux tournées de nourrissage ou aux opérations de capture. Un réseau social pour animaux qui a du sens : amusez-vous avec les vôtres et changez la vie de ceux qui n’ont encore personne.',
    ),
  ]),
  de('Deutsch', 'Sprache', 'Demnächst verfügbar bei', [
    (
      heading: 'Das soziale Netzwerk, in dem auch dein Haustier seinen Freundeskreis hat.',
      body: 'MateBlue ist die App, in der Haustiere und ihre Menschen ihren Alltag teilen. Erstelle ein Profil für dein Haustier, lade Fotos hoch, erzähle von seinen Abenteuern und entdecke andere Fellnasen in deiner Nähe. Vernetze dich mit Menschen, deren Tiere sich mit deinem verstehen, damit dein Hund neue Freunde findet. Verabredet euch im Park und geht gemeinsam spazieren. Teilen, kennenlernen und Kontakte knüpfen: Hier findet jede Pfote ihr Rudel.',
    ),
    (
      heading: 'Noch schöner ist es, wenn du denen hilfst, die es am dringendsten brauchen.',
      body: 'Auf MateBlue entdeckst du auch Tierschutzvereine in deiner Nähe. Verfolge ihre Geschichten, lerne Katzen und Hunde kennen, die eine Pflegestelle oder ein neues Zuhause suchen, und erfahre, wie du bei Fütterungsdiensten oder beim Einfangen von Tieren helfen kannst. Ein soziales Netzwerk für Haustiere mit Sinn: Hab Spaß mit deinen Tieren und verändere das Leben derer, die noch niemanden haben.',
    ),
  ]);

  const LandingLanguage(
    this.label,
    this.menuLabel,
    this.comingSoon,
    this.sections,
  );

  ({String title, List<String> labels}) get features => switch (this) {
    en => (
      title: 'Everything for your pet in one place',
      labels: [
        'Feed',
        'Search',
        'Profile',
        'Pet Manager',
        'Animal Welfare Groups',
      ],
    ),
    es => (
      title: 'Todo para tu mascota en un solo lugar',
      labels: [
        'Feed',
        'Buscador',
        'Perfil',
        'Gestor de mascotas',
        'Asociaciones',
      ],
    ),
    ca => (
      title: 'Tot per a la teva mascota en un sol lloc',
      labels: [
        'Feed',
        'Cercador',
        'Perfil',
        'Gestor de mascotes',
        'Associacions',
      ],
    ),
    fr => (
      title: 'Tout pour votre animal au même endroit',
      labels: [
        'Fil d’actualité',
        'Recherche',
        'Profil',
        'Gestion des animaux',
        'Associations',
      ],
    ),
    de => (
      title: 'Alles für dein Haustier an einem Ort',
      labels: [
        'Feed',
        'Suche',
        'Profil',
        'Haustierverwaltung',
        'Tierschutzvereine',
      ],
    ),
  };

  final String label;
  final String menuLabel;
  final String comingSoon;
  final List<({String heading, String body})> sections;
}
