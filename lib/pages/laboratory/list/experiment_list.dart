// physics expiriment and categories
import 'package:brainworld/pages/laboratory/simulations/dopplersimulation/doppler_experiment.dart';
import 'package:brainworld/pages/laboratory/simulations/dopplersimulation/doppler_experiment.dart';
import 'package:brainworld/pages/laboratory/simulations/pendulumsimulation/pendulum_experiment.dart';
import 'package:brainworld/pages/laboratory/simulations/pendulumsimulation/pendulum_simulation.dart';
import 'package:brainworld/pages/laboratory/simulations/springsimulation/my_spring_simulation.dart';
import 'package:brainworld/pages/laboratory/simulations/acidbasesimulation/acidbase_titration.dart';
import 'package:brainworld/pages/laboratory/simulations/acidbasesimulation/acidbase_experiment.dart';
import 'package:brainworld/pages/laboratory/simulations/springsimulation/springconstant_expirement.dart';

var forceEnergy = [
  {
    "title": "Conservation of Mechanical Energy in a Pendulum",
    "lock": false,
    "simulation": PendulumExperiment(),
    "explanation": ""
  },
  {
    "title": "Study of Simple Machines (lever, pulley, inclined plane)",
    "lock": true
  },
  {
    "title": "Measurement of Spring Constant",
    "lock": false,
    "simulation": SpringConstantExperiment()
  },
  {"title": "Collision and Conservation of Momentum", "lock": true},
  {"title": "Hooke's Law Verification with Springs", "lock": true},
];
var electricityMagnetism = [
  {"title": "Ohm's Law Verification", "lock": true},
  // {"title": "Series and Parallel Circuits Analysis", "lock": true},
  // {"title": "Magnetic Field Mapping around Magnets", "lock": true},
  // {"title": "Faraday's Law and Electromagnetic Induction", "lock": true},
  {"title": "Charging and Discharging of Capacitors", "lock": true},
];
var wavesExperimentsList = [
  {
    "title": "Doppler Effect Simulation",
    "lock": false,
    "simulation": DopplerExperiment()
  },
  {"title": "Reflection of Waves (sound or light)", "lock": true},
  {"title": "Standing Waves in Strings", "lock": true},
  {"title": "Interference of Water Waves", "lock": true},
  {"title": "Resonance in Pipes or Tubes", "lock": true},
];
var heatTemperature = [
  {"title": "Specific Heat Capacity Measurement", "lock": true},
  {"title": "Thermal Expansion in Solids", "lock": true},
  // {
  //   "title": "Conduction, Convection, and Radiation Demonstrations",
  //   "lock": true
  // },
  // {"title": "Boyle's Law Experiment with Gases", "lock": true},
  // {"title": "Newton's Law of Cooling Verification", "lock": true},
];
var motionExperimentsList = [
  {"title": "Free Fall and Projectile Motion", "lock": true},
  {"title": "Friction Force Measurement on Different Surfaces", "lock": true},
  // {
  //   "title": "Newton's Second Law with Different Masses and Forces",
  //   "lock": true
  // },
  // {"title": "Angular Motion and Moment of Inertia Analysis", "lock": true},
  // {
  //   "title": "Conservation of Angular Momentum in Rotating Objects",
  //   "lock": true
  // },
];
// chem expiriment and categories
var chemicalReactions = [
  {
    "title": "Acid-Base Titration Simulation",
    "lock": false,
    "simulation": AcidBaseExperiment()
  },
  {"title": "Precipitation Reactions and Solubility Rules", "lock": true},
  {"title": "Redox Reaction and Electrochemical Cells", "lock": true},
  {"title": "Reaction Kinetics and Rate Determination", "lock": true},
];

var statesofMatter = [
  // {"title": "Gas Laws and Behavior of Gases (Boyle's, Charles's, Avogadro's Laws)", "lock": true},
  {"title": "Ideal Gas Law Verification", "lock": true},
  {"title": "Phase Diagrams and Changes of State", "lock": true},
  // {"title": "Colligative Properties of Solutions", "lock": true},
];
var atomicStructure = [
  {"title": "Bohr's Model of the Atom Visualization", "lock": true},
  {"title": "Electron Configuration and Periodic Trends", "lock": true},
  {"title": "Absorption and Emission Spectra Simulation", "lock": true},
  {"title": "Quantum Mechanical Model and Orbital Shapes", "lock": true},
];
var chemicalBonding = [
  {"title": "Covalent and Ionic Bond Formation", "lock": true},
  {"title": "Intermolecular Forces and Properties of Liquids", "lock": true},
  {"title": "Lewis Structures and Resonance", "lock": true},
];
var thermoDynamics = [
  {"title": "Enthalpy Change in Chemical Reactions", "lock": true},
  {"title": "Hess's Law and Heat of Formation Calculation", "lock": true},
];
var acidsBases = [
  {
    "title": "pH Measurement and Acid-Base Strength",
    "lock": false,
    "simulation": AcidBaseExperiment()
  },
  {"title": "Buffer Solutions and pH Regulation", "lock": true},
  {
    "title": "Acid-Base Titration and Indicator Choice",
    "lock": false,
    "simulation": AcidBaseExperiment()
  },
];
// var electrochemistry = [
//   {
//     "title": "Electrolysis and Faraday's Laws",
//   },
//   {
//     "title": "Nernst Equation and Cell Potential",
//   },
//   {
//     "title": "Galvanic Cell Simulation and Cell Diagrams",
//   },
//   {
//     "title": "Electroplating and Redox Reactions",
//   }
// ];
// var organicChemistry = [
//   {"title": "Isomerism and Structure Identification", "lock": true},
//   {"title": "Reaction Mechanisms and Organic Synthesis", "lock": true},
//   {"title": "Functional Group Tests and Organic Compounds", "lock": true},
//   {"title": "Nomenclature and Properties of Organic Compounds", "lock": true},
// ];

// biology expiriment and categories
var cellBiology = [
  {"title": "Virtual Cell Structure Exploration", "lock": true},
  {"title": "Simulation of Mitosis and Meiosis", "lock": true},
  {"title": "Osmosis and Diffusion in Cells", "lock": true},
  {"title": "Cell Membrane Permeability Experiments", "lock": true},
];
var genetics = [
  {
    "title": "Punnett Square and Mendelian Inheritance Simulation",
    "lock": true
  },
  // {"title": "DNA Replication Process Visualization", "lock": true},
  // {"title": "Genetic Engineering and Recombinant DNA", "lock": true},
  {"title": "Investigating Human Traits and Heredity", "lock": true},
];
var anatomyPhysiology = [
  {"title": "Interactive Human Body Systems Exploration", "lock": true},
  // {"title": "Muscle Contraction Simulation and Muscle Types", "lock": true},
  // {"title": "Cardiovascular System Dynamics and Heart Rate", "lock": true},
  // {"title": "Nervous System Response to Stimuli", "lock": true},
];
var botany = [
  // {"title": "Plant Growth and Development Visualization", "lock": true},
  {"title": "Photosynthesis Process and Light Reactions", "lock": true},
  // {"title": "Transpiration and Water Movement in Plants", "lock": true},
  // {"title": "Plant Anatomy and Tissue Types", "lock": true},
];
var zoology = [
  // {"title": "Animal Behavior Observations and Ethology", "lock": false},
  // {"title": "Comparative Anatomy of Vertebrates", "lock": false},
  // {"title": "Reproductive Strategies and Life Cycles", "lock": false},
  {"title": "Adaptations to Different Environments", "lock": true},
];
