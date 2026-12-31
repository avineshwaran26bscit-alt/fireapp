import 'package:material_ui/material_ui.dart';

class FireClassInfo {
  final String code;
  final String name;
  final String examples;
  final String recommended;
  final String avoid;
  final Color color;
  final IconData icon;

  const FireClassInfo({
    required this.code,
    required this.name,
    required this.examples,
    required this.recommended,
    required this.avoid,
    required this.color,
    required this.icon,
  });
}

class PassStep {
  final String letter;
  final String title;
  final String description;
  final IconData icon;

  const PassStep({
    required this.letter,
    required this.title,
    required this.description,
    required this.icon,
  });
}

class PreventionItem {
  final String id;
  final String area;
  final String title;
  final String tip;

  const PreventionItem({
    required this.id,
    required this.area,
    required this.title,
    required this.tip,
  });
}

class EmergencyProtocol {
  final String title;
  final String subtitle;
  final List<String> steps;
  final IconData icon;
  final Color color;

  const EmergencyProtocol({
    required this.title,
    required this.subtitle,
    required this.steps,
    required this.icon,
    required this.color,
  });
}

class QuizQuestion {
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;

  const QuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });
}

abstract final class FireWiseData {
  static const fireClasses = <FireClassInfo>[
    FireClassInfo(
      code: 'A',
      name: 'Ordinary Combustibles',
      examples: 'Wood, paper, cloth, trash, plastics',
      recommended: 'Water, Foam, or ABC Dry Chemical',
      avoid: 'Do not leave embers unattended after extinguishing.',
      color: Color(0xFF16A34A),
      icon: Icons.park_outlined,
    ),
    FireClassInfo(
      code: 'B',
      name: 'Flammable Liquids',
      examples: 'Petrol, paint, oil, solvents, alcohol',
      recommended: 'Foam, CO₂, or Dry Chemical (ABC/BC)',
      avoid: 'Never use water — it spreads burning liquid.',
      color: Color(0xFFDC2626),
      icon: Icons.local_gas_station_outlined,
    ),
    FireClassInfo(
      code: 'C',
      name: 'Electrical Equipment',
      examples: 'Live wiring, appliances, servers, fuse boxes',
      recommended: 'CO₂ or Dry Chemical (ABC/BC)',
      avoid: 'Never use water or foam on live electricity.',
      color: Color(0xFF2563EB),
      icon: Icons.bolt_outlined,
    ),
    FireClassInfo(
      code: 'D',
      name: 'Combustible Metals',
      examples: 'Magnesium, titanium, sodium, potassium',
      recommended: 'Specialized Class D Dry Powder',
      avoid: 'Never use water, CO₂, or standard ABC powder.',
      color: Color(0xFFD97706),
      icon: Icons.science_outlined,
    ),
    FireClassInfo(
      code: 'K',
      name: 'Cooking Oils & Fats',
      examples: 'Deep fryers, vegetable oil, grease pans',
      recommended: 'Wet Chemical Extinguisher or Fire Blanket',
      avoid: 'Never pour water on a grease fire — it explodes.',
      color: Color(0xFF7C3AED),
      icon: Icons.soup_kitchen_outlined,
    ),
  ];

  static const passSteps = <PassStep>[
    PassStep(
      letter: 'P',
      title: 'Pull the Pin',
      description: 'Pull the safety pin at the top of the extinguisher to break the tamper seal.',
      icon: Icons.lock_open_outlined,
    ),
    PassStep(
      letter: 'A',
      title: 'Aim Low',
      description: 'Point the nozzle or hose at the base of the fire, not at the flames.',
      icon: Icons.gps_fixed_outlined,
    ),
    PassStep(
      letter: 'S',
      title: 'Squeeze the Lever',
      description: 'Squeeze the handle slowly and evenly to discharge the extinguishing agent.',
      icon: Icons.pan_tool_alt_outlined,
    ),
    PassStep(
      letter: 'S',
      title: 'Sweep Side to Side',
      description: 'Move the nozzle smoothly from side to side across the base until the fire is out.',
      icon: Icons.swap_horiz_outlined,
    ),
  ];

  static const preventionChecklist = <PreventionItem>[
    PreventionItem(
      id: 'smoke_alarms',
      area: 'Home-Wide',
      title: 'Test smoke alarms monthly',
      tip: 'Install alarms on every level and replace batteries once a year.',
    ),
    PreventionItem(
      id: 'kitchen_watch',
      area: 'Kitchen',
      title: 'Never leave cooking unattended',
      tip: 'Keep dish towels, paper rolls, and curtains away from burners.',
    ),
    PreventionItem(
      id: 'power_strips',
      area: 'Electrical',
      title: 'Avoid overloaded power strips',
      tip: 'Plug high-wattage appliances directly into wall outlets and replace frayed cords.',
    ),
    PreventionItem(
      id: 'extinguisher_ready',
      area: 'Equipment',
      title: 'Check extinguisher pressure gauge',
      tip: 'Keep the needle in the green zone and place extinguishers near exits.',
    ),
    PreventionItem(
      id: 'clear_exits',
      area: 'Evacuation',
      title: 'Keep hallways and exits clear',
      tip: 'Make sure doors and windows can open easily from the inside without a key.',
    ),
    PreventionItem(
      id: 'flammables',
      area: 'Storage',
      title: 'Store flammables safely',
      tip: 'Keep fuels, paints, and aerosols away from heaters and ignition sources.',
    ),
  ];

  static const emergencyProtocols = <EmergencyProtocol>[
    EmergencyProtocol(
      title: 'R.A.C.E. Response',
      subtitle: 'Standard procedure when discovering a fire',
      icon: Icons.health_and_safety_outlined,
      color: Color(0xFFD9381E),
      steps: [
        'Rescue: Help anyone in immediate danger if it is safe to do so.',
        'Alarm: Pull the nearest fire alarm and call emergency services.',
        'Contain: Close doors behind you to slow the spread of smoke and fire.',
        'Evacuate / Extinguish: Evacuate immediately, or fight only a small fire if trained.',
      ],
    ),
    EmergencyProtocol(
      title: 'Stop, Drop & Roll',
      subtitle: 'If your clothing catches fire',
      icon: Icons.accessibility_new_outlined,
      color: Color(0xFFEA580C),
      steps: [
        'Stop: Do not run — running feeds oxygen to the flames.',
        'Drop: Immediately drop to the ground and cover your face with your hands.',
        'Roll: Roll back and forth until the flames are completely smothered.',
      ],
    ),
    EmergencyProtocol(
      title: 'Safe Evacuation Rules',
      subtitle: 'Getting out safely during heavy smoke',
      icon: Icons.directions_run_outlined,
      color: Color(0xFF2563EB),
      steps: [
        'Stay low to the ground where the air is cooler and cleaner.',
        'Test closed doors with the back of your hand before opening.',
        'Always use stairs — never take an elevator during a fire.',
        'Meet at your designated outside assembly point and never re-enter.',
      ],
    ),
  ];

  static const quizQuestions = <QuizQuestion>[
    QuizQuestion(
      question: 'What does the "A" in the P.A.S.S. extinguisher technique stand for?',
      options: ['Activate the alarm', 'Aim at the base of the fire', 'Avoid smoke', 'Apply water first'],
      correctIndex: 1,
      explanation: 'Always aim at the base of the fire where the fuel source is burning, not at the top of the flames.',
    ),
    QuizQuestion(
      question: 'Which extinguisher should you NEVER use on a grease (Class K) kitchen fire?',
      options: ['Wet chemical', 'Water', 'Fire blanket', 'All of the above'],
      correctIndex: 1,
      explanation: 'Pouring water on burning oil causes it to vaporize instantly and splatter flaming grease.',
    ),
    QuizQuestion(
      question: 'What type of fire is classified as Class C?',
      options: ['Wood and paper', 'Flammable liquids', 'Live electrical equipment', 'Combustible metals'],
      correctIndex: 2,
      explanation: 'Class C fires involve energized electrical equipment, so use non-conductive agents like CO₂ or dry chemical.',
    ),
    QuizQuestion(
      question: 'During a building fire, how should you exit a smoke-filled hallway?',
      options: ['Run upright quickly', 'Use the elevator', 'Crawl low under the smoke', 'Open every window first'],
      correctIndex: 2,
      explanation: 'Smoke and toxic gases rise toward the ceiling, so staying low gives you cleaner, cooler air to breathe.',
    ),
    QuizQuestion(
      question: 'If your clothes catch fire, what should you do immediately?',
      options: ['Run to the nearest shower', 'Stop, drop, and roll', 'Wave your arms', 'Look for a fan'],
      correctIndex: 1,
      explanation: 'Stopping, dropping to the ground, covering your face, and rolling starves the flames of oxygen.',
    ),
  ];
}
