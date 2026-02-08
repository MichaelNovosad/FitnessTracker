//
//  ExercisesModel.swift
//  FitnessTracker
//
//  Created by Michael Novosad on 08.02.2026.
//

import Foundation

final class ExercisesModel {

    init() { }
    
    private static let keysByGroup: [MuscleGroup: [String]] = [
        .chest: [
            "archer_push_up","bench_press","cable_fly","chest_dips","chest_fly_machine",
            "clapping_push_up","decline_bench_press","decline_push_up","diamond_push_up",
            "dumbbell_fly","dumbbell_press","floor_press","incline_bench_press",
            "incline_dumbbell_press","incline_fly","isometric_push_up","landmine_press",
            "medicine_ball_push_up","pec_deck","plate_press","pullover","push_up",
            "resistance_band_press","single_arm_press","smith_machine_press","squeeze_press",
            "stability_ball_push_up","tempo_push_up","weighted_push_up","wide_push_up"
        ],
        .back: [
            "barbell_row","barbell_shrug","chin_up","close_lat_pulldown","deadlift",
            "dumbbell_row","dumbbell_shrug","face_pull","farmer_walk","good_morning",
            "hyperextension","inverted_row","landmine_row","lat_pulldown","meadows_row",
            "pull_up","rack_pull","renegade_row","resistance_band_row","reverse_grip_pulldown",
            "romanian_deadlift","seated_row","shrugs","single_arm_dumbbell_row",
            "sumo_deadlift","superman_hold","straight_arm_pulldown","t_bar_row",
            "wide_pull_up","trap_bar_deadlift"
        ],
        .legs: [
            "box_jump","bulgarian_split_squat","calf_raise","curtsy_lunge","donkey_calf_raise",
            "front_squat","glute_bridge","goblet_squat","hack_squat","hip_thrust",
            "jump_squat","kettlebell_swing","leg_curl","leg_extension","leg_press",
            "lunges","pause_squat","pistol_squat","resistance_band_squat","reverse_lunges",
            "seated_calf_raise","sled_pull","sled_push","single_leg_press","squat",
            "step_up","sumo_squat","tempo_squat","walking_lunges","wall_sit"
        ],
        .shoulders: [
            "arnold_press","band_pull_apart","battle_ropes","cable_front_raise","cable_lateral_raise",
            "dumbbell_shoulder_press","face_pull","front_raise","handstand_push_up",
            "incline_rear_delt_raise","kettlebell_press","kettlebell_push_press",
            "landmine_shoulder_press","lateral_raise","machine_shoulder_press","overhead_hold",
            "overhead_press","plate_front_raise","push_press","rear_delt_fly","reverse_pec_deck",
            "scaption_raise","shoulder_taps","single_arm_overhead_press","t_raise","upright_row",
            "wall_handstand_hold","y_raise","barbell_shrug","dumbbell_shrug"
        ],
        .arms: [
            "barbell_curl","bench_dips","cable_curl","close_grip_bench_press","concentration_curl",
            "cross_body_hammer_curl","drag_curl","dumbbell_curl","ez_bar_curl","hammer_curl",
            "incline_curl","lying_tricep_extension","overhead_rope_extension","overhead_tricep_extension",
            "preacher_curl","resistance_band_curl","resistance_band_pushdown","reverse_curl",
            "reverse_grip_pushdown","rope_pushdown","single_arm_pushdown","skull_crusher",
            "spider_curl","tricep_dips","tricep_kickback","tricep_pushdown","wrist_curl",
            "reverse_wrist_curl","zottman_curl","tricep_pushdown"
        ],
        .core: [
            "ab_rollout","bear_crawl","bicycle_crunch","cable_crunch","crunch","dead_bug",
            "dragon_flag","flutter_kicks","forearm_plank","hanging_leg_raise","hollow_hold",
            "jackknife","l_sit","leg_raise","medicine_ball_slam","mountain_climbers","plank",
            "plank_shoulder_tap","reverse_crunch","russian_twist","side_plank","side_plank_rotation",
            "sit_up","stability_ball_crunch","superman","toes_to_bar","turkish_get_up","v_sit",
            "windshield_wipers","woodchopper"
        ]
    ]

    /// Localise a key from Localizable.xcstrings / Localizable.strings
    private static func loc(_ key: String, bundle: Bundle = .main) -> String {
        NSLocalizedString(key, bundle: bundle, comment: "")
    }

    /// Title for group ("Chest"/"Грудь")
    static func groupTitle(_ group: MuscleGroup, bundle: Bundle = .main) -> String {
        loc(group.titleKey, bundle: bundle)
    }

    /// Returns localised exercise names, sorted A→Z for current language
    static func exerciseNames(for group: MuscleGroup, bundle: Bundle = .main) -> [String] {
        let keys = keysByGroup[group] ?? []
        return keys
            .map { loc($0, bundle: bundle) }
            .sorted { $0.localizedStandardCompare($1) == .orderedAscending }
    }

    /// If you prefer the keys (already sorted by localized name)
    static func exerciseKeysSorted(for group: MuscleGroup, bundle: Bundle = .main) -> [String] {
        let keys = keysByGroup[group] ?? []
        return keys.sorted {
            loc($0, bundle: bundle).localizedStandardCompare(loc($1, bundle: bundle)) == .orderedAscending
        }
    }
}
