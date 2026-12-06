// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'serializers.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializers _$serializers = (Serializers().toBuilder()
      ..add(FetchPolicy.serializer)
      ..add(GBoolean_comparison_exp.serializer)
      ..add(GInt_comparison_exp.serializer)
      ..add(GPokemonCatalogData.serializer)
      ..add(GPokemonCatalogData_pokemon.serializer)
      ..add(GPokemonCatalogData_pokemon_aggregate.serializer)
      ..add(GPokemonCatalogData_pokemon_aggregate_aggregate.serializer)
      ..add(GPokemonCatalogData_pokemon_pokemonsprites.serializer)
      ..add(GPokemonCatalogData_pokemon_pokemontypes.serializer)
      ..add(GPokemonCatalogData_pokemon_pokemontypes_type.serializer)
      ..add(GPokemonCatalogData_pokemon_species.serializer)
      ..add(GPokemonCatalogData_pokemon_stats.serializer)
      ..add(GPokemonCatalogData_pokemon_stats_stat.serializer)
      ..add(GPokemonCatalogReq.serializer)
      ..add(GPokemonCatalogVars.serializer)
      ..add(GPokemonDetailData.serializer)
      ..add(GPokemonDetailData_pokemon.serializer)
      ..add(GPokemonDetailData_pokemon_abilities.serializer)
      ..add(GPokemonDetailData_pokemon_abilities_ability.serializer)
      ..add(GPokemonDetailData_pokemon_abilities_ability_effects.serializer)
      ..add(GPokemonDetailData_pokemon_abilities_ability_flavorTexts.serializer)
      ..add(GPokemonDetailData_pokemon_abilities_ability_flavorTexts_language
          .serializer)
      ..add(GPokemonDetailData_pokemon_abilities_ability_names.serializer)
      ..add(GPokemonDetailData_pokemon_abilities_ability_names_language
          .serializer)
      ..add(GPokemonDetailData_pokemon_moves.serializer)
      ..add(GPokemonDetailData_pokemon_moves_method.serializer)
      ..add(GPokemonDetailData_pokemon_moves_move.serializer)
      ..add(GPokemonDetailData_pokemon_moves_move_names.serializer)
      ..add(GPokemonDetailData_pokemon_moves_move_names_language.serializer)
      ..add(GPokemonDetailData_pokemon_moves_versionGroup.serializer)
      ..add(GPokemonDetailData_pokemon_species.serializer)
      ..add(GPokemonDetailData_pokemon_species_eggGroups.serializer)
      ..add(GPokemonDetailData_pokemon_species_eggGroups_egggroup.serializer)
      ..add(GPokemonDetailData_pokemon_species_eggGroups_egggroup_names
          .serializer)
      ..add(GPokemonDetailData_pokemon_species_eggGroups_egggroup_names_language
          .serializer)
      ..add(GPokemonDetailData_pokemon_species_evolutionChain.serializer)
      ..add(
          GPokemonDetailData_pokemon_species_evolutionChain_species.serializer)
      ..add(GPokemonDetailData_pokemon_species_evolutionChain_species_evolutions
          .serializer)
      ..add(
          GPokemonDetailData_pokemon_species_evolutionChain_species_evolutions_trigger
              .serializer)
      ..add(GPokemonDetailData_pokemon_species_evolutionChain_species_names
          .serializer)
      ..add(
          GPokemonDetailData_pokemon_species_evolutionChain_species_names_language
              .serializer)
      ..add(GPokemonDetailData_pokemon_species_names.serializer)
      ..add(GPokemonDetailData_pokemon_species_names_language.serializer)
      ..add(GPokemonDetailData_pokemon_species_variants.serializer)
      ..add(GPokemonDetailData_pokemon_sprites.serializer)
      ..add(GPokemonDetailData_pokemon_stats.serializer)
      ..add(GPokemonDetailData_pokemon_stats_stat.serializer)
      ..add(GPokemonDetailData_pokemon_types.serializer)
      ..add(GPokemonDetailData_pokemon_types_type.serializer)
      ..add(GPokemonDetailData_pokemon_types_type_names.serializer)
      ..add(GPokemonDetailData_pokemon_types_type_names_language.serializer)
      ..add(GPokemonDetailData_typeEfficacies.serializer)
      ..add(GPokemonDetailData_typeEfficacies_attackingType.serializer)
      ..add(GPokemonDetailData_typeEfficacies_defendingType.serializer)
      ..add(GPokemonDetailReq.serializer)
      ..add(GPokemonDetailVars.serializer)
      ..add(GString_comparison_exp.serializer)
      ..add(Gability_aggregate_bool_exp.serializer)
      ..add(Gability_aggregate_bool_exp_bool_and.serializer)
      ..add(Gability_aggregate_bool_exp_bool_or.serializer)
      ..add(Gability_aggregate_bool_exp_count.serializer)
      ..add(Gability_aggregate_order_by.serializer)
      ..add(Gability_avg_order_by.serializer)
      ..add(Gability_bool_exp.serializer)
      ..add(Gability_max_order_by.serializer)
      ..add(Gability_min_order_by.serializer)
      ..add(Gability_order_by.serializer)
      ..add(Gability_select_column.serializer)
      ..add(
          Gability_select_column_ability_aggregate_bool_exp_bool_and_arguments_columns
              .serializer)
      ..add(
          Gability_select_column_ability_aggregate_bool_exp_bool_or_arguments_columns
              .serializer)
      ..add(Gability_stddev_order_by.serializer)
      ..add(Gability_stddev_pop_order_by.serializer)
      ..add(Gability_stddev_samp_order_by.serializer)
      ..add(Gability_sum_order_by.serializer)
      ..add(Gability_var_pop_order_by.serializer)
      ..add(Gability_var_samp_order_by.serializer)
      ..add(Gability_variance_order_by.serializer)
      ..add(Gabilitychange_aggregate_bool_exp.serializer)
      ..add(Gabilitychange_aggregate_bool_exp_count.serializer)
      ..add(Gabilitychange_aggregate_order_by.serializer)
      ..add(Gabilitychange_avg_order_by.serializer)
      ..add(Gabilitychange_bool_exp.serializer)
      ..add(Gabilitychange_max_order_by.serializer)
      ..add(Gabilitychange_min_order_by.serializer)
      ..add(Gabilitychange_order_by.serializer)
      ..add(Gabilitychange_select_column.serializer)
      ..add(Gabilitychange_stddev_order_by.serializer)
      ..add(Gabilitychange_stddev_pop_order_by.serializer)
      ..add(Gabilitychange_stddev_samp_order_by.serializer)
      ..add(Gabilitychange_sum_order_by.serializer)
      ..add(Gabilitychange_var_pop_order_by.serializer)
      ..add(Gabilitychange_var_samp_order_by.serializer)
      ..add(Gabilitychange_variance_order_by.serializer)
      ..add(Gabilitychangeeffecttext_aggregate_bool_exp.serializer)
      ..add(Gabilitychangeeffecttext_aggregate_bool_exp_count.serializer)
      ..add(Gabilitychangeeffecttext_aggregate_order_by.serializer)
      ..add(Gabilitychangeeffecttext_avg_order_by.serializer)
      ..add(Gabilitychangeeffecttext_bool_exp.serializer)
      ..add(Gabilitychangeeffecttext_max_order_by.serializer)
      ..add(Gabilitychangeeffecttext_min_order_by.serializer)
      ..add(Gabilitychangeeffecttext_order_by.serializer)
      ..add(Gabilitychangeeffecttext_select_column.serializer)
      ..add(Gabilitychangeeffecttext_stddev_order_by.serializer)
      ..add(Gabilitychangeeffecttext_stddev_pop_order_by.serializer)
      ..add(Gabilitychangeeffecttext_stddev_samp_order_by.serializer)
      ..add(Gabilitychangeeffecttext_sum_order_by.serializer)
      ..add(Gabilitychangeeffecttext_var_pop_order_by.serializer)
      ..add(Gabilitychangeeffecttext_var_samp_order_by.serializer)
      ..add(Gabilitychangeeffecttext_variance_order_by.serializer)
      ..add(Gabilityeffecttext_aggregate_bool_exp.serializer)
      ..add(Gabilityeffecttext_aggregate_bool_exp_count.serializer)
      ..add(Gabilityeffecttext_aggregate_order_by.serializer)
      ..add(Gabilityeffecttext_avg_order_by.serializer)
      ..add(Gabilityeffecttext_bool_exp.serializer)
      ..add(Gabilityeffecttext_max_order_by.serializer)
      ..add(Gabilityeffecttext_min_order_by.serializer)
      ..add(Gabilityeffecttext_order_by.serializer)
      ..add(Gabilityeffecttext_select_column.serializer)
      ..add(Gabilityeffecttext_stddev_order_by.serializer)
      ..add(Gabilityeffecttext_stddev_pop_order_by.serializer)
      ..add(Gabilityeffecttext_stddev_samp_order_by.serializer)
      ..add(Gabilityeffecttext_sum_order_by.serializer)
      ..add(Gabilityeffecttext_var_pop_order_by.serializer)
      ..add(Gabilityeffecttext_var_samp_order_by.serializer)
      ..add(Gabilityeffecttext_variance_order_by.serializer)
      ..add(Gabilityflavortext_aggregate_bool_exp.serializer)
      ..add(Gabilityflavortext_aggregate_bool_exp_count.serializer)
      ..add(Gabilityflavortext_aggregate_order_by.serializer)
      ..add(Gabilityflavortext_avg_order_by.serializer)
      ..add(Gabilityflavortext_bool_exp.serializer)
      ..add(Gabilityflavortext_max_order_by.serializer)
      ..add(Gabilityflavortext_min_order_by.serializer)
      ..add(Gabilityflavortext_order_by.serializer)
      ..add(Gabilityflavortext_select_column.serializer)
      ..add(Gabilityflavortext_stddev_order_by.serializer)
      ..add(Gabilityflavortext_stddev_pop_order_by.serializer)
      ..add(Gabilityflavortext_stddev_samp_order_by.serializer)
      ..add(Gabilityflavortext_sum_order_by.serializer)
      ..add(Gabilityflavortext_var_pop_order_by.serializer)
      ..add(Gabilityflavortext_var_samp_order_by.serializer)
      ..add(Gabilityflavortext_variance_order_by.serializer)
      ..add(Gabilityname_aggregate_bool_exp.serializer)
      ..add(Gabilityname_aggregate_bool_exp_count.serializer)
      ..add(Gabilityname_aggregate_order_by.serializer)
      ..add(Gabilityname_avg_order_by.serializer)
      ..add(Gabilityname_bool_exp.serializer)
      ..add(Gabilityname_max_order_by.serializer)
      ..add(Gabilityname_min_order_by.serializer)
      ..add(Gabilityname_order_by.serializer)
      ..add(Gabilityname_select_column.serializer)
      ..add(Gabilityname_stddev_order_by.serializer)
      ..add(Gabilityname_stddev_pop_order_by.serializer)
      ..add(Gabilityname_stddev_samp_order_by.serializer)
      ..add(Gabilityname_sum_order_by.serializer)
      ..add(Gabilityname_var_pop_order_by.serializer)
      ..add(Gabilityname_var_samp_order_by.serializer)
      ..add(Gabilityname_variance_order_by.serializer)
      ..add(Gberry_aggregate_bool_exp.serializer)
      ..add(Gberry_aggregate_bool_exp_count.serializer)
      ..add(Gberry_aggregate_order_by.serializer)
      ..add(Gberry_avg_order_by.serializer)
      ..add(Gberry_bool_exp.serializer)
      ..add(Gberry_max_order_by.serializer)
      ..add(Gberry_min_order_by.serializer)
      ..add(Gberry_order_by.serializer)
      ..add(Gberry_select_column.serializer)
      ..add(Gberry_stddev_order_by.serializer)
      ..add(Gberry_stddev_pop_order_by.serializer)
      ..add(Gberry_stddev_samp_order_by.serializer)
      ..add(Gberry_sum_order_by.serializer)
      ..add(Gberry_var_pop_order_by.serializer)
      ..add(Gberry_var_samp_order_by.serializer)
      ..add(Gberry_variance_order_by.serializer)
      ..add(Gberryfirmness_bool_exp.serializer)
      ..add(Gberryfirmness_order_by.serializer)
      ..add(Gberryfirmness_select_column.serializer)
      ..add(Gberryfirmnessname_aggregate_bool_exp.serializer)
      ..add(Gberryfirmnessname_aggregate_bool_exp_count.serializer)
      ..add(Gberryfirmnessname_aggregate_order_by.serializer)
      ..add(Gberryfirmnessname_avg_order_by.serializer)
      ..add(Gberryfirmnessname_bool_exp.serializer)
      ..add(Gberryfirmnessname_max_order_by.serializer)
      ..add(Gberryfirmnessname_min_order_by.serializer)
      ..add(Gberryfirmnessname_order_by.serializer)
      ..add(Gberryfirmnessname_select_column.serializer)
      ..add(Gberryfirmnessname_stddev_order_by.serializer)
      ..add(Gberryfirmnessname_stddev_pop_order_by.serializer)
      ..add(Gberryfirmnessname_stddev_samp_order_by.serializer)
      ..add(Gberryfirmnessname_sum_order_by.serializer)
      ..add(Gberryfirmnessname_var_pop_order_by.serializer)
      ..add(Gberryfirmnessname_var_samp_order_by.serializer)
      ..add(Gberryfirmnessname_variance_order_by.serializer)
      ..add(Gberryflavor_aggregate_bool_exp.serializer)
      ..add(Gberryflavor_aggregate_bool_exp_count.serializer)
      ..add(Gberryflavor_aggregate_order_by.serializer)
      ..add(Gberryflavor_avg_order_by.serializer)
      ..add(Gberryflavor_bool_exp.serializer)
      ..add(Gberryflavor_max_order_by.serializer)
      ..add(Gberryflavor_min_order_by.serializer)
      ..add(Gberryflavor_order_by.serializer)
      ..add(Gberryflavor_select_column.serializer)
      ..add(Gberryflavor_stddev_order_by.serializer)
      ..add(Gberryflavor_stddev_pop_order_by.serializer)
      ..add(Gberryflavor_stddev_samp_order_by.serializer)
      ..add(Gberryflavor_sum_order_by.serializer)
      ..add(Gberryflavor_var_pop_order_by.serializer)
      ..add(Gberryflavor_var_samp_order_by.serializer)
      ..add(Gberryflavor_variance_order_by.serializer)
      ..add(Gberryflavormap_aggregate_bool_exp.serializer)
      ..add(Gberryflavormap_aggregate_bool_exp_count.serializer)
      ..add(Gberryflavormap_aggregate_order_by.serializer)
      ..add(Gberryflavormap_avg_order_by.serializer)
      ..add(Gberryflavormap_bool_exp.serializer)
      ..add(Gberryflavormap_max_order_by.serializer)
      ..add(Gberryflavormap_min_order_by.serializer)
      ..add(Gberryflavormap_order_by.serializer)
      ..add(Gberryflavormap_select_column.serializer)
      ..add(Gberryflavormap_stddev_order_by.serializer)
      ..add(Gberryflavormap_stddev_pop_order_by.serializer)
      ..add(Gberryflavormap_stddev_samp_order_by.serializer)
      ..add(Gberryflavormap_sum_order_by.serializer)
      ..add(Gberryflavormap_var_pop_order_by.serializer)
      ..add(Gberryflavormap_var_samp_order_by.serializer)
      ..add(Gberryflavormap_variance_order_by.serializer)
      ..add(Gberryflavorname_aggregate_bool_exp.serializer)
      ..add(Gberryflavorname_aggregate_bool_exp_count.serializer)
      ..add(Gberryflavorname_aggregate_order_by.serializer)
      ..add(Gberryflavorname_avg_order_by.serializer)
      ..add(Gberryflavorname_bool_exp.serializer)
      ..add(Gberryflavorname_max_order_by.serializer)
      ..add(Gberryflavorname_min_order_by.serializer)
      ..add(Gberryflavorname_order_by.serializer)
      ..add(Gberryflavorname_select_column.serializer)
      ..add(Gberryflavorname_stddev_order_by.serializer)
      ..add(Gberryflavorname_stddev_pop_order_by.serializer)
      ..add(Gberryflavorname_stddev_samp_order_by.serializer)
      ..add(Gberryflavorname_sum_order_by.serializer)
      ..add(Gberryflavorname_var_pop_order_by.serializer)
      ..add(Gberryflavorname_var_samp_order_by.serializer)
      ..add(Gberryflavorname_variance_order_by.serializer)
      ..add(Gcharacteristic_aggregate_bool_exp.serializer)
      ..add(Gcharacteristic_aggregate_bool_exp_count.serializer)
      ..add(Gcharacteristic_aggregate_order_by.serializer)
      ..add(Gcharacteristic_avg_order_by.serializer)
      ..add(Gcharacteristic_bool_exp.serializer)
      ..add(Gcharacteristic_max_order_by.serializer)
      ..add(Gcharacteristic_min_order_by.serializer)
      ..add(Gcharacteristic_order_by.serializer)
      ..add(Gcharacteristic_select_column.serializer)
      ..add(Gcharacteristic_stddev_order_by.serializer)
      ..add(Gcharacteristic_stddev_pop_order_by.serializer)
      ..add(Gcharacteristic_stddev_samp_order_by.serializer)
      ..add(Gcharacteristic_sum_order_by.serializer)
      ..add(Gcharacteristic_var_pop_order_by.serializer)
      ..add(Gcharacteristic_var_samp_order_by.serializer)
      ..add(Gcharacteristic_variance_order_by.serializer)
      ..add(Gcharacteristicdescription_aggregate_bool_exp.serializer)
      ..add(Gcharacteristicdescription_aggregate_bool_exp_count.serializer)
      ..add(Gcharacteristicdescription_aggregate_order_by.serializer)
      ..add(Gcharacteristicdescription_avg_order_by.serializer)
      ..add(Gcharacteristicdescription_bool_exp.serializer)
      ..add(Gcharacteristicdescription_max_order_by.serializer)
      ..add(Gcharacteristicdescription_min_order_by.serializer)
      ..add(Gcharacteristicdescription_order_by.serializer)
      ..add(Gcharacteristicdescription_select_column.serializer)
      ..add(Gcharacteristicdescription_stddev_order_by.serializer)
      ..add(Gcharacteristicdescription_stddev_pop_order_by.serializer)
      ..add(Gcharacteristicdescription_stddev_samp_order_by.serializer)
      ..add(Gcharacteristicdescription_sum_order_by.serializer)
      ..add(Gcharacteristicdescription_var_pop_order_by.serializer)
      ..add(Gcharacteristicdescription_var_samp_order_by.serializer)
      ..add(Gcharacteristicdescription_variance_order_by.serializer)
      ..add(Gcontestcombo_aggregate_bool_exp.serializer)
      ..add(Gcontestcombo_aggregate_bool_exp_count.serializer)
      ..add(Gcontestcombo_aggregate_order_by.serializer)
      ..add(Gcontestcombo_avg_order_by.serializer)
      ..add(Gcontestcombo_bool_exp.serializer)
      ..add(Gcontestcombo_max_order_by.serializer)
      ..add(Gcontestcombo_min_order_by.serializer)
      ..add(Gcontestcombo_order_by.serializer)
      ..add(Gcontestcombo_select_column.serializer)
      ..add(Gcontestcombo_stddev_order_by.serializer)
      ..add(Gcontestcombo_stddev_pop_order_by.serializer)
      ..add(Gcontestcombo_stddev_samp_order_by.serializer)
      ..add(Gcontestcombo_sum_order_by.serializer)
      ..add(Gcontestcombo_var_pop_order_by.serializer)
      ..add(Gcontestcombo_var_samp_order_by.serializer)
      ..add(Gcontestcombo_variance_order_by.serializer)
      ..add(Gcontesteffect_bool_exp.serializer)
      ..add(Gcontesteffect_order_by.serializer)
      ..add(Gcontesteffect_select_column.serializer)
      ..add(Gcontesteffecteffecttext_aggregate_bool_exp.serializer)
      ..add(Gcontesteffecteffecttext_aggregate_bool_exp_count.serializer)
      ..add(Gcontesteffecteffecttext_aggregate_order_by.serializer)
      ..add(Gcontesteffecteffecttext_avg_order_by.serializer)
      ..add(Gcontesteffecteffecttext_bool_exp.serializer)
      ..add(Gcontesteffecteffecttext_max_order_by.serializer)
      ..add(Gcontesteffecteffecttext_min_order_by.serializer)
      ..add(Gcontesteffecteffecttext_order_by.serializer)
      ..add(Gcontesteffecteffecttext_select_column.serializer)
      ..add(Gcontesteffecteffecttext_stddev_order_by.serializer)
      ..add(Gcontesteffecteffecttext_stddev_pop_order_by.serializer)
      ..add(Gcontesteffecteffecttext_stddev_samp_order_by.serializer)
      ..add(Gcontesteffecteffecttext_sum_order_by.serializer)
      ..add(Gcontesteffecteffecttext_var_pop_order_by.serializer)
      ..add(Gcontesteffecteffecttext_var_samp_order_by.serializer)
      ..add(Gcontesteffecteffecttext_variance_order_by.serializer)
      ..add(Gcontesteffectflavortext_aggregate_bool_exp.serializer)
      ..add(Gcontesteffectflavortext_aggregate_bool_exp_count.serializer)
      ..add(Gcontesteffectflavortext_aggregate_order_by.serializer)
      ..add(Gcontesteffectflavortext_avg_order_by.serializer)
      ..add(Gcontesteffectflavortext_bool_exp.serializer)
      ..add(Gcontesteffectflavortext_max_order_by.serializer)
      ..add(Gcontesteffectflavortext_min_order_by.serializer)
      ..add(Gcontesteffectflavortext_order_by.serializer)
      ..add(Gcontesteffectflavortext_select_column.serializer)
      ..add(Gcontesteffectflavortext_stddev_order_by.serializer)
      ..add(Gcontesteffectflavortext_stddev_pop_order_by.serializer)
      ..add(Gcontesteffectflavortext_stddev_samp_order_by.serializer)
      ..add(Gcontesteffectflavortext_sum_order_by.serializer)
      ..add(Gcontesteffectflavortext_var_pop_order_by.serializer)
      ..add(Gcontesteffectflavortext_var_samp_order_by.serializer)
      ..add(Gcontesteffectflavortext_variance_order_by.serializer)
      ..add(Gcontesttype_bool_exp.serializer)
      ..add(Gcontesttype_order_by.serializer)
      ..add(Gcontesttype_select_column.serializer)
      ..add(Gcontesttypename_aggregate_bool_exp.serializer)
      ..add(Gcontesttypename_aggregate_bool_exp_count.serializer)
      ..add(Gcontesttypename_aggregate_order_by.serializer)
      ..add(Gcontesttypename_avg_order_by.serializer)
      ..add(Gcontesttypename_bool_exp.serializer)
      ..add(Gcontesttypename_max_order_by.serializer)
      ..add(Gcontesttypename_min_order_by.serializer)
      ..add(Gcontesttypename_order_by.serializer)
      ..add(Gcontesttypename_select_column.serializer)
      ..add(Gcontesttypename_stddev_order_by.serializer)
      ..add(Gcontesttypename_stddev_pop_order_by.serializer)
      ..add(Gcontesttypename_stddev_samp_order_by.serializer)
      ..add(Gcontesttypename_sum_order_by.serializer)
      ..add(Gcontesttypename_var_pop_order_by.serializer)
      ..add(Gcontesttypename_var_samp_order_by.serializer)
      ..add(Gcontesttypename_variance_order_by.serializer)
      ..add(Gcurrency_bool_exp.serializer)
      ..add(Gcurrency_order_by.serializer)
      ..add(Gcurrency_select_column.serializer)
      ..add(Gcurrencyname_aggregate_bool_exp.serializer)
      ..add(Gcurrencyname_aggregate_bool_exp_count.serializer)
      ..add(Gcurrencyname_aggregate_order_by.serializer)
      ..add(Gcurrencyname_avg_order_by.serializer)
      ..add(Gcurrencyname_bool_exp.serializer)
      ..add(Gcurrencyname_max_order_by.serializer)
      ..add(Gcurrencyname_min_order_by.serializer)
      ..add(Gcurrencyname_order_by.serializer)
      ..add(Gcurrencyname_select_column.serializer)
      ..add(Gcurrencyname_stddev_order_by.serializer)
      ..add(Gcurrencyname_stddev_pop_order_by.serializer)
      ..add(Gcurrencyname_stddev_samp_order_by.serializer)
      ..add(Gcurrencyname_sum_order_by.serializer)
      ..add(Gcurrencyname_var_pop_order_by.serializer)
      ..add(Gcurrencyname_var_samp_order_by.serializer)
      ..add(Gcurrencyname_variance_order_by.serializer)
      ..add(Gcursor_ordering.serializer)
      ..add(Gegggroup_bool_exp.serializer)
      ..add(Gegggroup_order_by.serializer)
      ..add(Gegggroup_select_column.serializer)
      ..add(Gegggroupname_aggregate_bool_exp.serializer)
      ..add(Gegggroupname_aggregate_bool_exp_count.serializer)
      ..add(Gegggroupname_aggregate_order_by.serializer)
      ..add(Gegggroupname_avg_order_by.serializer)
      ..add(Gegggroupname_bool_exp.serializer)
      ..add(Gegggroupname_max_order_by.serializer)
      ..add(Gegggroupname_min_order_by.serializer)
      ..add(Gegggroupname_order_by.serializer)
      ..add(Gegggroupname_select_column.serializer)
      ..add(Gegggroupname_stddev_order_by.serializer)
      ..add(Gegggroupname_stddev_pop_order_by.serializer)
      ..add(Gegggroupname_stddev_samp_order_by.serializer)
      ..add(Gegggroupname_sum_order_by.serializer)
      ..add(Gegggroupname_var_pop_order_by.serializer)
      ..add(Gegggroupname_var_samp_order_by.serializer)
      ..add(Gegggroupname_variance_order_by.serializer)
      ..add(Gencounter_aggregate_bool_exp.serializer)
      ..add(Gencounter_aggregate_bool_exp_count.serializer)
      ..add(Gencounter_aggregate_order_by.serializer)
      ..add(Gencounter_avg_order_by.serializer)
      ..add(Gencounter_bool_exp.serializer)
      ..add(Gencounter_max_order_by.serializer)
      ..add(Gencounter_min_order_by.serializer)
      ..add(Gencounter_order_by.serializer)
      ..add(Gencounter_select_column.serializer)
      ..add(Gencounter_stddev_order_by.serializer)
      ..add(Gencounter_stddev_pop_order_by.serializer)
      ..add(Gencounter_stddev_samp_order_by.serializer)
      ..add(Gencounter_sum_order_by.serializer)
      ..add(Gencounter_var_pop_order_by.serializer)
      ..add(Gencounter_var_samp_order_by.serializer)
      ..add(Gencounter_variance_order_by.serializer)
      ..add(Gencountercondition_bool_exp.serializer)
      ..add(Gencountercondition_order_by.serializer)
      ..add(Gencountercondition_select_column.serializer)
      ..add(Gencounterconditionname_aggregate_bool_exp.serializer)
      ..add(Gencounterconditionname_aggregate_bool_exp_count.serializer)
      ..add(Gencounterconditionname_aggregate_order_by.serializer)
      ..add(Gencounterconditionname_avg_order_by.serializer)
      ..add(Gencounterconditionname_bool_exp.serializer)
      ..add(Gencounterconditionname_max_order_by.serializer)
      ..add(Gencounterconditionname_min_order_by.serializer)
      ..add(Gencounterconditionname_order_by.serializer)
      ..add(Gencounterconditionname_select_column.serializer)
      ..add(Gencounterconditionname_stddev_order_by.serializer)
      ..add(Gencounterconditionname_stddev_pop_order_by.serializer)
      ..add(Gencounterconditionname_stddev_samp_order_by.serializer)
      ..add(Gencounterconditionname_sum_order_by.serializer)
      ..add(Gencounterconditionname_var_pop_order_by.serializer)
      ..add(Gencounterconditionname_var_samp_order_by.serializer)
      ..add(Gencounterconditionname_variance_order_by.serializer)
      ..add(Gencounterconditionvalue_aggregate_bool_exp.serializer)
      ..add(Gencounterconditionvalue_aggregate_bool_exp_bool_and.serializer)
      ..add(Gencounterconditionvalue_aggregate_bool_exp_bool_or.serializer)
      ..add(Gencounterconditionvalue_aggregate_bool_exp_count.serializer)
      ..add(Gencounterconditionvalue_aggregate_order_by.serializer)
      ..add(Gencounterconditionvalue_avg_order_by.serializer)
      ..add(Gencounterconditionvalue_bool_exp.serializer)
      ..add(Gencounterconditionvalue_max_order_by.serializer)
      ..add(Gencounterconditionvalue_min_order_by.serializer)
      ..add(Gencounterconditionvalue_order_by.serializer)
      ..add(Gencounterconditionvalue_select_column.serializer)
      ..add(
          Gencounterconditionvalue_select_column_encounterconditionvalue_aggregate_bool_exp_bool_and_arguments_columns
              .serializer)
      ..add(
          Gencounterconditionvalue_select_column_encounterconditionvalue_aggregate_bool_exp_bool_or_arguments_columns
              .serializer)
      ..add(Gencounterconditionvalue_stddev_order_by.serializer)
      ..add(Gencounterconditionvalue_stddev_pop_order_by.serializer)
      ..add(Gencounterconditionvalue_stddev_samp_order_by.serializer)
      ..add(Gencounterconditionvalue_sum_order_by.serializer)
      ..add(Gencounterconditionvalue_var_pop_order_by.serializer)
      ..add(Gencounterconditionvalue_var_samp_order_by.serializer)
      ..add(Gencounterconditionvalue_variance_order_by.serializer)
      ..add(Gencounterconditionvaluemap_aggregate_bool_exp.serializer)
      ..add(Gencounterconditionvaluemap_aggregate_bool_exp_count.serializer)
      ..add(Gencounterconditionvaluemap_aggregate_order_by.serializer)
      ..add(Gencounterconditionvaluemap_avg_order_by.serializer)
      ..add(Gencounterconditionvaluemap_bool_exp.serializer)
      ..add(Gencounterconditionvaluemap_max_order_by.serializer)
      ..add(Gencounterconditionvaluemap_min_order_by.serializer)
      ..add(Gencounterconditionvaluemap_order_by.serializer)
      ..add(Gencounterconditionvaluemap_select_column.serializer)
      ..add(Gencounterconditionvaluemap_stddev_order_by.serializer)
      ..add(Gencounterconditionvaluemap_stddev_pop_order_by.serializer)
      ..add(Gencounterconditionvaluemap_stddev_samp_order_by.serializer)
      ..add(Gencounterconditionvaluemap_sum_order_by.serializer)
      ..add(Gencounterconditionvaluemap_var_pop_order_by.serializer)
      ..add(Gencounterconditionvaluemap_var_samp_order_by.serializer)
      ..add(Gencounterconditionvaluemap_variance_order_by.serializer)
      ..add(Gencounterconditionvaluename_aggregate_bool_exp.serializer)
      ..add(Gencounterconditionvaluename_aggregate_bool_exp_count.serializer)
      ..add(Gencounterconditionvaluename_aggregate_order_by.serializer)
      ..add(Gencounterconditionvaluename_avg_order_by.serializer)
      ..add(Gencounterconditionvaluename_bool_exp.serializer)
      ..add(Gencounterconditionvaluename_max_order_by.serializer)
      ..add(Gencounterconditionvaluename_min_order_by.serializer)
      ..add(Gencounterconditionvaluename_order_by.serializer)
      ..add(Gencounterconditionvaluename_select_column.serializer)
      ..add(Gencounterconditionvaluename_stddev_order_by.serializer)
      ..add(Gencounterconditionvaluename_stddev_pop_order_by.serializer)
      ..add(Gencounterconditionvaluename_stddev_samp_order_by.serializer)
      ..add(Gencounterconditionvaluename_sum_order_by.serializer)
      ..add(Gencounterconditionvaluename_var_pop_order_by.serializer)
      ..add(Gencounterconditionvaluename_var_samp_order_by.serializer)
      ..add(Gencounterconditionvaluename_variance_order_by.serializer)
      ..add(Gencountermethod_bool_exp.serializer)
      ..add(Gencountermethod_order_by.serializer)
      ..add(Gencountermethod_select_column.serializer)
      ..add(Gencountermethodname_aggregate_bool_exp.serializer)
      ..add(Gencountermethodname_aggregate_bool_exp_count.serializer)
      ..add(Gencountermethodname_aggregate_order_by.serializer)
      ..add(Gencountermethodname_avg_order_by.serializer)
      ..add(Gencountermethodname_bool_exp.serializer)
      ..add(Gencountermethodname_max_order_by.serializer)
      ..add(Gencountermethodname_min_order_by.serializer)
      ..add(Gencountermethodname_order_by.serializer)
      ..add(Gencountermethodname_select_column.serializer)
      ..add(Gencountermethodname_stddev_order_by.serializer)
      ..add(Gencountermethodname_stddev_pop_order_by.serializer)
      ..add(Gencountermethodname_stddev_samp_order_by.serializer)
      ..add(Gencountermethodname_sum_order_by.serializer)
      ..add(Gencountermethodname_var_pop_order_by.serializer)
      ..add(Gencountermethodname_var_samp_order_by.serializer)
      ..add(Gencountermethodname_variance_order_by.serializer)
      ..add(Gencounterslot_aggregate_bool_exp.serializer)
      ..add(Gencounterslot_aggregate_bool_exp_count.serializer)
      ..add(Gencounterslot_aggregate_order_by.serializer)
      ..add(Gencounterslot_avg_order_by.serializer)
      ..add(Gencounterslot_bool_exp.serializer)
      ..add(Gencounterslot_max_order_by.serializer)
      ..add(Gencounterslot_min_order_by.serializer)
      ..add(Gencounterslot_order_by.serializer)
      ..add(Gencounterslot_select_column.serializer)
      ..add(Gencounterslot_stddev_order_by.serializer)
      ..add(Gencounterslot_stddev_pop_order_by.serializer)
      ..add(Gencounterslot_stddev_samp_order_by.serializer)
      ..add(Gencounterslot_sum_order_by.serializer)
      ..add(Gencounterslot_var_pop_order_by.serializer)
      ..add(Gencounterslot_var_samp_order_by.serializer)
      ..add(Gencounterslot_variance_order_by.serializer)
      ..add(Gevolutionchain_aggregate_bool_exp.serializer)
      ..add(Gevolutionchain_aggregate_bool_exp_count.serializer)
      ..add(Gevolutionchain_aggregate_order_by.serializer)
      ..add(Gevolutionchain_avg_order_by.serializer)
      ..add(Gevolutionchain_bool_exp.serializer)
      ..add(Gevolutionchain_max_order_by.serializer)
      ..add(Gevolutionchain_min_order_by.serializer)
      ..add(Gevolutionchain_order_by.serializer)
      ..add(Gevolutionchain_select_column.serializer)
      ..add(Gevolutionchain_stddev_order_by.serializer)
      ..add(Gevolutionchain_stddev_pop_order_by.serializer)
      ..add(Gevolutionchain_stddev_samp_order_by.serializer)
      ..add(Gevolutionchain_sum_order_by.serializer)
      ..add(Gevolutionchain_var_pop_order_by.serializer)
      ..add(Gevolutionchain_var_samp_order_by.serializer)
      ..add(Gevolutionchain_variance_order_by.serializer)
      ..add(Gevolutiontrigger_bool_exp.serializer)
      ..add(Gevolutiontrigger_order_by.serializer)
      ..add(Gevolutiontrigger_select_column.serializer)
      ..add(Gevolutiontriggername_aggregate_bool_exp.serializer)
      ..add(Gevolutiontriggername_aggregate_bool_exp_count.serializer)
      ..add(Gevolutiontriggername_aggregate_order_by.serializer)
      ..add(Gevolutiontriggername_avg_order_by.serializer)
      ..add(Gevolutiontriggername_bool_exp.serializer)
      ..add(Gevolutiontriggername_max_order_by.serializer)
      ..add(Gevolutiontriggername_min_order_by.serializer)
      ..add(Gevolutiontriggername_order_by.serializer)
      ..add(Gevolutiontriggername_select_column.serializer)
      ..add(Gevolutiontriggername_stddev_order_by.serializer)
      ..add(Gevolutiontriggername_stddev_pop_order_by.serializer)
      ..add(Gevolutiontriggername_stddev_samp_order_by.serializer)
      ..add(Gevolutiontriggername_sum_order_by.serializer)
      ..add(Gevolutiontriggername_var_pop_order_by.serializer)
      ..add(Gevolutiontriggername_var_samp_order_by.serializer)
      ..add(Gevolutiontriggername_variance_order_by.serializer)
      ..add(Gevolutionvariable_aggregate_bool_exp.serializer)
      ..add(Gevolutionvariable_aggregate_bool_exp_count.serializer)
      ..add(Gevolutionvariable_aggregate_order_by.serializer)
      ..add(Gevolutionvariable_avg_order_by.serializer)
      ..add(Gevolutionvariable_bool_exp.serializer)
      ..add(Gevolutionvariable_max_order_by.serializer)
      ..add(Gevolutionvariable_min_order_by.serializer)
      ..add(Gevolutionvariable_order_by.serializer)
      ..add(Gevolutionvariable_select_column.serializer)
      ..add(Gevolutionvariable_stddev_order_by.serializer)
      ..add(Gevolutionvariable_stddev_pop_order_by.serializer)
      ..add(Gevolutionvariable_stddev_samp_order_by.serializer)
      ..add(Gevolutionvariable_sum_order_by.serializer)
      ..add(Gevolutionvariable_var_pop_order_by.serializer)
      ..add(Gevolutionvariable_var_samp_order_by.serializer)
      ..add(Gevolutionvariable_variance_order_by.serializer)
      ..add(Gevolutionvariabledescription_aggregate_bool_exp.serializer)
      ..add(Gevolutionvariabledescription_aggregate_bool_exp_count.serializer)
      ..add(Gevolutionvariabledescription_aggregate_order_by.serializer)
      ..add(Gevolutionvariabledescription_avg_order_by.serializer)
      ..add(Gevolutionvariabledescription_bool_exp.serializer)
      ..add(Gevolutionvariabledescription_max_order_by.serializer)
      ..add(Gevolutionvariabledescription_min_order_by.serializer)
      ..add(Gevolutionvariabledescription_order_by.serializer)
      ..add(Gevolutionvariabledescription_select_column.serializer)
      ..add(Gevolutionvariabledescription_stddev_order_by.serializer)
      ..add(Gevolutionvariabledescription_stddev_pop_order_by.serializer)
      ..add(Gevolutionvariabledescription_stddev_samp_order_by.serializer)
      ..add(Gevolutionvariabledescription_sum_order_by.serializer)
      ..add(Gevolutionvariabledescription_var_pop_order_by.serializer)
      ..add(Gevolutionvariabledescription_var_samp_order_by.serializer)
      ..add(Gevolutionvariabledescription_variance_order_by.serializer)
      ..add(Gevolutionvariablename_aggregate_bool_exp.serializer)
      ..add(Gevolutionvariablename_aggregate_bool_exp_count.serializer)
      ..add(Gevolutionvariablename_aggregate_order_by.serializer)
      ..add(Gevolutionvariablename_avg_order_by.serializer)
      ..add(Gevolutionvariablename_bool_exp.serializer)
      ..add(Gevolutionvariablename_max_order_by.serializer)
      ..add(Gevolutionvariablename_min_order_by.serializer)
      ..add(Gevolutionvariablename_order_by.serializer)
      ..add(Gevolutionvariablename_select_column.serializer)
      ..add(Gevolutionvariablename_stddev_order_by.serializer)
      ..add(Gevolutionvariablename_stddev_pop_order_by.serializer)
      ..add(Gevolutionvariablename_stddev_samp_order_by.serializer)
      ..add(Gevolutionvariablename_sum_order_by.serializer)
      ..add(Gevolutionvariablename_var_pop_order_by.serializer)
      ..add(Gevolutionvariablename_var_samp_order_by.serializer)
      ..add(Gevolutionvariablename_variance_order_by.serializer)
      ..add(Gexperience_aggregate_bool_exp.serializer)
      ..add(Gexperience_aggregate_bool_exp_count.serializer)
      ..add(Gexperience_aggregate_order_by.serializer)
      ..add(Gexperience_avg_order_by.serializer)
      ..add(Gexperience_bool_exp.serializer)
      ..add(Gexperience_max_order_by.serializer)
      ..add(Gexperience_min_order_by.serializer)
      ..add(Gexperience_order_by.serializer)
      ..add(Gexperience_select_column.serializer)
      ..add(Gexperience_stddev_order_by.serializer)
      ..add(Gexperience_stddev_pop_order_by.serializer)
      ..add(Gexperience_stddev_samp_order_by.serializer)
      ..add(Gexperience_sum_order_by.serializer)
      ..add(Gexperience_var_pop_order_by.serializer)
      ..add(Gexperience_var_samp_order_by.serializer)
      ..add(Gexperience_variance_order_by.serializer)
      ..add(Gfloat8.serializer)
      ..add(Gfloat8_comparison_exp.serializer)
      ..add(Ggender_bool_exp.serializer)
      ..add(Ggender_order_by.serializer)
      ..add(Ggender_select_column.serializer)
      ..add(Ggeneration_aggregate_bool_exp.serializer)
      ..add(Ggeneration_aggregate_bool_exp_count.serializer)
      ..add(Ggeneration_aggregate_order_by.serializer)
      ..add(Ggeneration_avg_order_by.serializer)
      ..add(Ggeneration_bool_exp.serializer)
      ..add(Ggeneration_max_order_by.serializer)
      ..add(Ggeneration_min_order_by.serializer)
      ..add(Ggeneration_order_by.serializer)
      ..add(Ggeneration_select_column.serializer)
      ..add(Ggeneration_stddev_order_by.serializer)
      ..add(Ggeneration_stddev_pop_order_by.serializer)
      ..add(Ggeneration_stddev_samp_order_by.serializer)
      ..add(Ggeneration_sum_order_by.serializer)
      ..add(Ggeneration_var_pop_order_by.serializer)
      ..add(Ggeneration_var_samp_order_by.serializer)
      ..add(Ggeneration_variance_order_by.serializer)
      ..add(Ggenerationname_aggregate_bool_exp.serializer)
      ..add(Ggenerationname_aggregate_bool_exp_count.serializer)
      ..add(Ggenerationname_aggregate_order_by.serializer)
      ..add(Ggenerationname_avg_order_by.serializer)
      ..add(Ggenerationname_bool_exp.serializer)
      ..add(Ggenerationname_max_order_by.serializer)
      ..add(Ggenerationname_min_order_by.serializer)
      ..add(Ggenerationname_order_by.serializer)
      ..add(Ggenerationname_select_column.serializer)
      ..add(Ggenerationname_stddev_order_by.serializer)
      ..add(Ggenerationname_stddev_pop_order_by.serializer)
      ..add(Ggenerationname_stddev_samp_order_by.serializer)
      ..add(Ggenerationname_sum_order_by.serializer)
      ..add(Ggenerationname_var_pop_order_by.serializer)
      ..add(Ggenerationname_var_samp_order_by.serializer)
      ..add(Ggenerationname_variance_order_by.serializer)
      ..add(Ggrowthrate_bool_exp.serializer)
      ..add(Ggrowthrate_order_by.serializer)
      ..add(Ggrowthrate_select_column.serializer)
      ..add(Ggrowthratedescription_aggregate_bool_exp.serializer)
      ..add(Ggrowthratedescription_aggregate_bool_exp_count.serializer)
      ..add(Ggrowthratedescription_aggregate_order_by.serializer)
      ..add(Ggrowthratedescription_avg_order_by.serializer)
      ..add(Ggrowthratedescription_bool_exp.serializer)
      ..add(Ggrowthratedescription_max_order_by.serializer)
      ..add(Ggrowthratedescription_min_order_by.serializer)
      ..add(Ggrowthratedescription_order_by.serializer)
      ..add(Ggrowthratedescription_select_column.serializer)
      ..add(Ggrowthratedescription_stddev_order_by.serializer)
      ..add(Ggrowthratedescription_stddev_pop_order_by.serializer)
      ..add(Ggrowthratedescription_stddev_samp_order_by.serializer)
      ..add(Ggrowthratedescription_sum_order_by.serializer)
      ..add(Ggrowthratedescription_var_pop_order_by.serializer)
      ..add(Ggrowthratedescription_var_samp_order_by.serializer)
      ..add(Ggrowthratedescription_variance_order_by.serializer)
      ..add(Gitem_aggregate_bool_exp.serializer)
      ..add(Gitem_aggregate_bool_exp_count.serializer)
      ..add(Gitem_aggregate_order_by.serializer)
      ..add(Gitem_avg_order_by.serializer)
      ..add(Gitem_bool_exp.serializer)
      ..add(Gitem_max_order_by.serializer)
      ..add(Gitem_min_order_by.serializer)
      ..add(Gitem_order_by.serializer)
      ..add(Gitem_select_column.serializer)
      ..add(Gitem_stddev_order_by.serializer)
      ..add(Gitem_stddev_pop_order_by.serializer)
      ..add(Gitem_stddev_samp_order_by.serializer)
      ..add(Gitem_sum_order_by.serializer)
      ..add(Gitem_var_pop_order_by.serializer)
      ..add(Gitem_var_samp_order_by.serializer)
      ..add(Gitem_variance_order_by.serializer)
      ..add(Gitemattribute_bool_exp.serializer)
      ..add(Gitemattribute_order_by.serializer)
      ..add(Gitemattribute_select_column.serializer)
      ..add(Gitemattributedescription_aggregate_bool_exp.serializer)
      ..add(Gitemattributedescription_aggregate_bool_exp_count.serializer)
      ..add(Gitemattributedescription_aggregate_order_by.serializer)
      ..add(Gitemattributedescription_avg_order_by.serializer)
      ..add(Gitemattributedescription_bool_exp.serializer)
      ..add(Gitemattributedescription_max_order_by.serializer)
      ..add(Gitemattributedescription_min_order_by.serializer)
      ..add(Gitemattributedescription_order_by.serializer)
      ..add(Gitemattributedescription_select_column.serializer)
      ..add(Gitemattributedescription_stddev_order_by.serializer)
      ..add(Gitemattributedescription_stddev_pop_order_by.serializer)
      ..add(Gitemattributedescription_stddev_samp_order_by.serializer)
      ..add(Gitemattributedescription_sum_order_by.serializer)
      ..add(Gitemattributedescription_var_pop_order_by.serializer)
      ..add(Gitemattributedescription_var_samp_order_by.serializer)
      ..add(Gitemattributedescription_variance_order_by.serializer)
      ..add(Gitemattributemap_aggregate_bool_exp.serializer)
      ..add(Gitemattributemap_aggregate_bool_exp_count.serializer)
      ..add(Gitemattributemap_aggregate_order_by.serializer)
      ..add(Gitemattributemap_avg_order_by.serializer)
      ..add(Gitemattributemap_bool_exp.serializer)
      ..add(Gitemattributemap_max_order_by.serializer)
      ..add(Gitemattributemap_min_order_by.serializer)
      ..add(Gitemattributemap_order_by.serializer)
      ..add(Gitemattributemap_select_column.serializer)
      ..add(Gitemattributemap_stddev_order_by.serializer)
      ..add(Gitemattributemap_stddev_pop_order_by.serializer)
      ..add(Gitemattributemap_stddev_samp_order_by.serializer)
      ..add(Gitemattributemap_sum_order_by.serializer)
      ..add(Gitemattributemap_var_pop_order_by.serializer)
      ..add(Gitemattributemap_var_samp_order_by.serializer)
      ..add(Gitemattributemap_variance_order_by.serializer)
      ..add(Gitemattributename_aggregate_bool_exp.serializer)
      ..add(Gitemattributename_aggregate_bool_exp_count.serializer)
      ..add(Gitemattributename_aggregate_order_by.serializer)
      ..add(Gitemattributename_avg_order_by.serializer)
      ..add(Gitemattributename_bool_exp.serializer)
      ..add(Gitemattributename_max_order_by.serializer)
      ..add(Gitemattributename_min_order_by.serializer)
      ..add(Gitemattributename_order_by.serializer)
      ..add(Gitemattributename_select_column.serializer)
      ..add(Gitemattributename_stddev_order_by.serializer)
      ..add(Gitemattributename_stddev_pop_order_by.serializer)
      ..add(Gitemattributename_stddev_samp_order_by.serializer)
      ..add(Gitemattributename_sum_order_by.serializer)
      ..add(Gitemattributename_var_pop_order_by.serializer)
      ..add(Gitemattributename_var_samp_order_by.serializer)
      ..add(Gitemattributename_variance_order_by.serializer)
      ..add(Gitemcategory_aggregate_bool_exp.serializer)
      ..add(Gitemcategory_aggregate_bool_exp_count.serializer)
      ..add(Gitemcategory_aggregate_order_by.serializer)
      ..add(Gitemcategory_avg_order_by.serializer)
      ..add(Gitemcategory_bool_exp.serializer)
      ..add(Gitemcategory_max_order_by.serializer)
      ..add(Gitemcategory_min_order_by.serializer)
      ..add(Gitemcategory_order_by.serializer)
      ..add(Gitemcategory_select_column.serializer)
      ..add(Gitemcategory_stddev_order_by.serializer)
      ..add(Gitemcategory_stddev_pop_order_by.serializer)
      ..add(Gitemcategory_stddev_samp_order_by.serializer)
      ..add(Gitemcategory_sum_order_by.serializer)
      ..add(Gitemcategory_var_pop_order_by.serializer)
      ..add(Gitemcategory_var_samp_order_by.serializer)
      ..add(Gitemcategory_variance_order_by.serializer)
      ..add(Gitemcategoryname_aggregate_bool_exp.serializer)
      ..add(Gitemcategoryname_aggregate_bool_exp_count.serializer)
      ..add(Gitemcategoryname_aggregate_order_by.serializer)
      ..add(Gitemcategoryname_avg_order_by.serializer)
      ..add(Gitemcategoryname_bool_exp.serializer)
      ..add(Gitemcategoryname_max_order_by.serializer)
      ..add(Gitemcategoryname_min_order_by.serializer)
      ..add(Gitemcategoryname_order_by.serializer)
      ..add(Gitemcategoryname_select_column.serializer)
      ..add(Gitemcategoryname_stddev_order_by.serializer)
      ..add(Gitemcategoryname_stddev_pop_order_by.serializer)
      ..add(Gitemcategoryname_stddev_samp_order_by.serializer)
      ..add(Gitemcategoryname_sum_order_by.serializer)
      ..add(Gitemcategoryname_var_pop_order_by.serializer)
      ..add(Gitemcategoryname_var_samp_order_by.serializer)
      ..add(Gitemcategoryname_variance_order_by.serializer)
      ..add(Gitemeffecttext_aggregate_bool_exp.serializer)
      ..add(Gitemeffecttext_aggregate_bool_exp_count.serializer)
      ..add(Gitemeffecttext_aggregate_order_by.serializer)
      ..add(Gitemeffecttext_avg_order_by.serializer)
      ..add(Gitemeffecttext_bool_exp.serializer)
      ..add(Gitemeffecttext_max_order_by.serializer)
      ..add(Gitemeffecttext_min_order_by.serializer)
      ..add(Gitemeffecttext_order_by.serializer)
      ..add(Gitemeffecttext_select_column.serializer)
      ..add(Gitemeffecttext_stddev_order_by.serializer)
      ..add(Gitemeffecttext_stddev_pop_order_by.serializer)
      ..add(Gitemeffecttext_stddev_samp_order_by.serializer)
      ..add(Gitemeffecttext_sum_order_by.serializer)
      ..add(Gitemeffecttext_var_pop_order_by.serializer)
      ..add(Gitemeffecttext_var_samp_order_by.serializer)
      ..add(Gitemeffecttext_variance_order_by.serializer)
      ..add(Gitemflavortext_aggregate_bool_exp.serializer)
      ..add(Gitemflavortext_aggregate_bool_exp_count.serializer)
      ..add(Gitemflavortext_aggregate_order_by.serializer)
      ..add(Gitemflavortext_avg_order_by.serializer)
      ..add(Gitemflavortext_bool_exp.serializer)
      ..add(Gitemflavortext_max_order_by.serializer)
      ..add(Gitemflavortext_min_order_by.serializer)
      ..add(Gitemflavortext_order_by.serializer)
      ..add(Gitemflavortext_select_column.serializer)
      ..add(Gitemflavortext_stddev_order_by.serializer)
      ..add(Gitemflavortext_stddev_pop_order_by.serializer)
      ..add(Gitemflavortext_stddev_samp_order_by.serializer)
      ..add(Gitemflavortext_sum_order_by.serializer)
      ..add(Gitemflavortext_var_pop_order_by.serializer)
      ..add(Gitemflavortext_var_samp_order_by.serializer)
      ..add(Gitemflavortext_variance_order_by.serializer)
      ..add(Gitemflingeffect_bool_exp.serializer)
      ..add(Gitemflingeffect_order_by.serializer)
      ..add(Gitemflingeffect_select_column.serializer)
      ..add(Gitemflingeffecteffecttext_aggregate_bool_exp.serializer)
      ..add(Gitemflingeffecteffecttext_aggregate_bool_exp_count.serializer)
      ..add(Gitemflingeffecteffecttext_aggregate_order_by.serializer)
      ..add(Gitemflingeffecteffecttext_avg_order_by.serializer)
      ..add(Gitemflingeffecteffecttext_bool_exp.serializer)
      ..add(Gitemflingeffecteffecttext_max_order_by.serializer)
      ..add(Gitemflingeffecteffecttext_min_order_by.serializer)
      ..add(Gitemflingeffecteffecttext_order_by.serializer)
      ..add(Gitemflingeffecteffecttext_select_column.serializer)
      ..add(Gitemflingeffecteffecttext_stddev_order_by.serializer)
      ..add(Gitemflingeffecteffecttext_stddev_pop_order_by.serializer)
      ..add(Gitemflingeffecteffecttext_stddev_samp_order_by.serializer)
      ..add(Gitemflingeffecteffecttext_sum_order_by.serializer)
      ..add(Gitemflingeffecteffecttext_var_pop_order_by.serializer)
      ..add(Gitemflingeffecteffecttext_var_samp_order_by.serializer)
      ..add(Gitemflingeffecteffecttext_variance_order_by.serializer)
      ..add(Gitemgameindex_aggregate_bool_exp.serializer)
      ..add(Gitemgameindex_aggregate_bool_exp_count.serializer)
      ..add(Gitemgameindex_aggregate_order_by.serializer)
      ..add(Gitemgameindex_avg_order_by.serializer)
      ..add(Gitemgameindex_bool_exp.serializer)
      ..add(Gitemgameindex_max_order_by.serializer)
      ..add(Gitemgameindex_min_order_by.serializer)
      ..add(Gitemgameindex_order_by.serializer)
      ..add(Gitemgameindex_select_column.serializer)
      ..add(Gitemgameindex_stddev_order_by.serializer)
      ..add(Gitemgameindex_stddev_pop_order_by.serializer)
      ..add(Gitemgameindex_stddev_samp_order_by.serializer)
      ..add(Gitemgameindex_sum_order_by.serializer)
      ..add(Gitemgameindex_var_pop_order_by.serializer)
      ..add(Gitemgameindex_var_samp_order_by.serializer)
      ..add(Gitemgameindex_variance_order_by.serializer)
      ..add(Gitemname_aggregate_bool_exp.serializer)
      ..add(Gitemname_aggregate_bool_exp_count.serializer)
      ..add(Gitemname_aggregate_order_by.serializer)
      ..add(Gitemname_avg_order_by.serializer)
      ..add(Gitemname_bool_exp.serializer)
      ..add(Gitemname_max_order_by.serializer)
      ..add(Gitemname_min_order_by.serializer)
      ..add(Gitemname_order_by.serializer)
      ..add(Gitemname_select_column.serializer)
      ..add(Gitemname_stddev_order_by.serializer)
      ..add(Gitemname_stddev_pop_order_by.serializer)
      ..add(Gitemname_stddev_samp_order_by.serializer)
      ..add(Gitemname_sum_order_by.serializer)
      ..add(Gitemname_var_pop_order_by.serializer)
      ..add(Gitemname_var_samp_order_by.serializer)
      ..add(Gitemname_variance_order_by.serializer)
      ..add(Gitempocket_bool_exp.serializer)
      ..add(Gitempocket_order_by.serializer)
      ..add(Gitempocket_select_column.serializer)
      ..add(Gitempocketname_aggregate_bool_exp.serializer)
      ..add(Gitempocketname_aggregate_bool_exp_count.serializer)
      ..add(Gitempocketname_aggregate_order_by.serializer)
      ..add(Gitempocketname_avg_order_by.serializer)
      ..add(Gitempocketname_bool_exp.serializer)
      ..add(Gitempocketname_max_order_by.serializer)
      ..add(Gitempocketname_min_order_by.serializer)
      ..add(Gitempocketname_order_by.serializer)
      ..add(Gitempocketname_select_column.serializer)
      ..add(Gitempocketname_stddev_order_by.serializer)
      ..add(Gitempocketname_stddev_pop_order_by.serializer)
      ..add(Gitempocketname_stddev_samp_order_by.serializer)
      ..add(Gitempocketname_sum_order_by.serializer)
      ..add(Gitempocketname_var_pop_order_by.serializer)
      ..add(Gitempocketname_var_samp_order_by.serializer)
      ..add(Gitempocketname_variance_order_by.serializer)
      ..add(Gitemprice_aggregate_bool_exp.serializer)
      ..add(Gitemprice_aggregate_bool_exp_count.serializer)
      ..add(Gitemprice_aggregate_order_by.serializer)
      ..add(Gitemprice_avg_order_by.serializer)
      ..add(Gitemprice_bool_exp.serializer)
      ..add(Gitemprice_max_order_by.serializer)
      ..add(Gitemprice_min_order_by.serializer)
      ..add(Gitemprice_order_by.serializer)
      ..add(Gitemprice_select_column.serializer)
      ..add(Gitemprice_stddev_order_by.serializer)
      ..add(Gitemprice_stddev_pop_order_by.serializer)
      ..add(Gitemprice_stddev_samp_order_by.serializer)
      ..add(Gitemprice_stream_cursor_input.serializer)
      ..add(Gitemprice_stream_cursor_value_input.serializer)
      ..add(Gitemprice_sum_order_by.serializer)
      ..add(Gitemprice_var_pop_order_by.serializer)
      ..add(Gitemprice_var_samp_order_by.serializer)
      ..add(Gitemprice_variance_order_by.serializer)
      ..add(Gitemsprites_aggregate_bool_exp.serializer)
      ..add(Gitemsprites_aggregate_bool_exp_count.serializer)
      ..add(Gitemsprites_aggregate_order_by.serializer)
      ..add(Gitemsprites_avg_order_by.serializer)
      ..add(Gitemsprites_bool_exp.serializer)
      ..add(Gitemsprites_max_order_by.serializer)
      ..add(Gitemsprites_min_order_by.serializer)
      ..add(Gitemsprites_order_by.serializer)
      ..add(Gitemsprites_select_column.serializer)
      ..add(Gitemsprites_stddev_order_by.serializer)
      ..add(Gitemsprites_stddev_pop_order_by.serializer)
      ..add(Gitemsprites_stddev_samp_order_by.serializer)
      ..add(Gitemsprites_sum_order_by.serializer)
      ..add(Gitemsprites_var_pop_order_by.serializer)
      ..add(Gitemsprites_var_samp_order_by.serializer)
      ..add(Gitemsprites_variance_order_by.serializer)
      ..add(Gjsonb.serializer)
      ..add(Gjsonb_cast_exp.serializer)
      ..add(Gjsonb_comparison_exp.serializer)
      ..add(Glanguage_bool_exp.serializer)
      ..add(Glanguage_order_by.serializer)
      ..add(Glanguage_select_column.serializer)
      ..add(Glanguagename_aggregate_bool_exp.serializer)
      ..add(Glanguagename_aggregate_bool_exp_count.serializer)
      ..add(Glanguagename_aggregate_order_by.serializer)
      ..add(Glanguagename_avg_order_by.serializer)
      ..add(Glanguagename_bool_exp.serializer)
      ..add(Glanguagename_max_order_by.serializer)
      ..add(Glanguagename_min_order_by.serializer)
      ..add(Glanguagename_order_by.serializer)
      ..add(Glanguagename_select_column.serializer)
      ..add(Glanguagename_stddev_order_by.serializer)
      ..add(Glanguagename_stddev_pop_order_by.serializer)
      ..add(Glanguagename_stddev_samp_order_by.serializer)
      ..add(Glanguagename_sum_order_by.serializer)
      ..add(Glanguagename_var_pop_order_by.serializer)
      ..add(Glanguagename_var_samp_order_by.serializer)
      ..add(Glanguagename_variance_order_by.serializer)
      ..add(Glocation_aggregate_bool_exp.serializer)
      ..add(Glocation_aggregate_bool_exp_count.serializer)
      ..add(Glocation_aggregate_order_by.serializer)
      ..add(Glocation_avg_order_by.serializer)
      ..add(Glocation_bool_exp.serializer)
      ..add(Glocation_max_order_by.serializer)
      ..add(Glocation_min_order_by.serializer)
      ..add(Glocation_order_by.serializer)
      ..add(Glocation_select_column.serializer)
      ..add(Glocation_stddev_order_by.serializer)
      ..add(Glocation_stddev_pop_order_by.serializer)
      ..add(Glocation_stddev_samp_order_by.serializer)
      ..add(Glocation_sum_order_by.serializer)
      ..add(Glocation_var_pop_order_by.serializer)
      ..add(Glocation_var_samp_order_by.serializer)
      ..add(Glocation_variance_order_by.serializer)
      ..add(Glocationarea_aggregate_bool_exp.serializer)
      ..add(Glocationarea_aggregate_bool_exp_count.serializer)
      ..add(Glocationarea_aggregate_order_by.serializer)
      ..add(Glocationarea_avg_order_by.serializer)
      ..add(Glocationarea_bool_exp.serializer)
      ..add(Glocationarea_max_order_by.serializer)
      ..add(Glocationarea_min_order_by.serializer)
      ..add(Glocationarea_order_by.serializer)
      ..add(Glocationarea_select_column.serializer)
      ..add(Glocationarea_stddev_order_by.serializer)
      ..add(Glocationarea_stddev_pop_order_by.serializer)
      ..add(Glocationarea_stddev_samp_order_by.serializer)
      ..add(Glocationarea_sum_order_by.serializer)
      ..add(Glocationarea_var_pop_order_by.serializer)
      ..add(Glocationarea_var_samp_order_by.serializer)
      ..add(Glocationarea_variance_order_by.serializer)
      ..add(Glocationareaencounterrate_aggregate_bool_exp.serializer)
      ..add(Glocationareaencounterrate_aggregate_bool_exp_count.serializer)
      ..add(Glocationareaencounterrate_aggregate_order_by.serializer)
      ..add(Glocationareaencounterrate_avg_order_by.serializer)
      ..add(Glocationareaencounterrate_bool_exp.serializer)
      ..add(Glocationareaencounterrate_max_order_by.serializer)
      ..add(Glocationareaencounterrate_min_order_by.serializer)
      ..add(Glocationareaencounterrate_order_by.serializer)
      ..add(Glocationareaencounterrate_select_column.serializer)
      ..add(Glocationareaencounterrate_stddev_order_by.serializer)
      ..add(Glocationareaencounterrate_stddev_pop_order_by.serializer)
      ..add(Glocationareaencounterrate_stddev_samp_order_by.serializer)
      ..add(Glocationareaencounterrate_sum_order_by.serializer)
      ..add(Glocationareaencounterrate_var_pop_order_by.serializer)
      ..add(Glocationareaencounterrate_var_samp_order_by.serializer)
      ..add(Glocationareaencounterrate_variance_order_by.serializer)
      ..add(Glocationareaname_aggregate_bool_exp.serializer)
      ..add(Glocationareaname_aggregate_bool_exp_count.serializer)
      ..add(Glocationareaname_aggregate_order_by.serializer)
      ..add(Glocationareaname_avg_order_by.serializer)
      ..add(Glocationareaname_bool_exp.serializer)
      ..add(Glocationareaname_max_order_by.serializer)
      ..add(Glocationareaname_min_order_by.serializer)
      ..add(Glocationareaname_order_by.serializer)
      ..add(Glocationareaname_select_column.serializer)
      ..add(Glocationareaname_stddev_order_by.serializer)
      ..add(Glocationareaname_stddev_pop_order_by.serializer)
      ..add(Glocationareaname_stddev_samp_order_by.serializer)
      ..add(Glocationareaname_sum_order_by.serializer)
      ..add(Glocationareaname_var_pop_order_by.serializer)
      ..add(Glocationareaname_var_samp_order_by.serializer)
      ..add(Glocationareaname_variance_order_by.serializer)
      ..add(Glocationgameindex_aggregate_bool_exp.serializer)
      ..add(Glocationgameindex_aggregate_bool_exp_count.serializer)
      ..add(Glocationgameindex_aggregate_order_by.serializer)
      ..add(Glocationgameindex_avg_order_by.serializer)
      ..add(Glocationgameindex_bool_exp.serializer)
      ..add(Glocationgameindex_max_order_by.serializer)
      ..add(Glocationgameindex_min_order_by.serializer)
      ..add(Glocationgameindex_order_by.serializer)
      ..add(Glocationgameindex_select_column.serializer)
      ..add(Glocationgameindex_stddev_order_by.serializer)
      ..add(Glocationgameindex_stddev_pop_order_by.serializer)
      ..add(Glocationgameindex_stddev_samp_order_by.serializer)
      ..add(Glocationgameindex_sum_order_by.serializer)
      ..add(Glocationgameindex_var_pop_order_by.serializer)
      ..add(Glocationgameindex_var_samp_order_by.serializer)
      ..add(Glocationgameindex_variance_order_by.serializer)
      ..add(Glocationname_aggregate_bool_exp.serializer)
      ..add(Glocationname_aggregate_bool_exp_count.serializer)
      ..add(Glocationname_aggregate_order_by.serializer)
      ..add(Glocationname_avg_order_by.serializer)
      ..add(Glocationname_bool_exp.serializer)
      ..add(Glocationname_max_order_by.serializer)
      ..add(Glocationname_min_order_by.serializer)
      ..add(Glocationname_order_by.serializer)
      ..add(Glocationname_select_column.serializer)
      ..add(Glocationname_stddev_order_by.serializer)
      ..add(Glocationname_stddev_pop_order_by.serializer)
      ..add(Glocationname_stddev_samp_order_by.serializer)
      ..add(Glocationname_sum_order_by.serializer)
      ..add(Glocationname_var_pop_order_by.serializer)
      ..add(Glocationname_var_samp_order_by.serializer)
      ..add(Glocationname_variance_order_by.serializer)
      ..add(Gmachine_aggregate_bool_exp.serializer)
      ..add(Gmachine_aggregate_bool_exp_count.serializer)
      ..add(Gmachine_aggregate_order_by.serializer)
      ..add(Gmachine_avg_order_by.serializer)
      ..add(Gmachine_bool_exp.serializer)
      ..add(Gmachine_max_order_by.serializer)
      ..add(Gmachine_min_order_by.serializer)
      ..add(Gmachine_order_by.serializer)
      ..add(Gmachine_select_column.serializer)
      ..add(Gmachine_stddev_order_by.serializer)
      ..add(Gmachine_stddev_pop_order_by.serializer)
      ..add(Gmachine_stddev_samp_order_by.serializer)
      ..add(Gmachine_sum_order_by.serializer)
      ..add(Gmachine_var_pop_order_by.serializer)
      ..add(Gmachine_var_samp_order_by.serializer)
      ..add(Gmachine_variance_order_by.serializer)
      ..add(Gmove_aggregate_bool_exp.serializer)
      ..add(Gmove_aggregate_bool_exp_count.serializer)
      ..add(Gmove_aggregate_order_by.serializer)
      ..add(Gmove_avg_order_by.serializer)
      ..add(Gmove_bool_exp.serializer)
      ..add(Gmove_max_order_by.serializer)
      ..add(Gmove_min_order_by.serializer)
      ..add(Gmove_order_by.serializer)
      ..add(Gmove_select_column.serializer)
      ..add(Gmove_stddev_order_by.serializer)
      ..add(Gmove_stddev_pop_order_by.serializer)
      ..add(Gmove_stddev_samp_order_by.serializer)
      ..add(Gmove_sum_order_by.serializer)
      ..add(Gmove_var_pop_order_by.serializer)
      ..add(Gmove_var_samp_order_by.serializer)
      ..add(Gmove_variance_order_by.serializer)
      ..add(Gmoveattribute_bool_exp.serializer)
      ..add(Gmoveattribute_order_by.serializer)
      ..add(Gmoveattribute_select_column.serializer)
      ..add(Gmoveattributedescription_aggregate_bool_exp.serializer)
      ..add(Gmoveattributedescription_aggregate_bool_exp_count.serializer)
      ..add(Gmoveattributedescription_aggregate_order_by.serializer)
      ..add(Gmoveattributedescription_avg_order_by.serializer)
      ..add(Gmoveattributedescription_bool_exp.serializer)
      ..add(Gmoveattributedescription_max_order_by.serializer)
      ..add(Gmoveattributedescription_min_order_by.serializer)
      ..add(Gmoveattributedescription_order_by.serializer)
      ..add(Gmoveattributedescription_select_column.serializer)
      ..add(Gmoveattributedescription_stddev_order_by.serializer)
      ..add(Gmoveattributedescription_stddev_pop_order_by.serializer)
      ..add(Gmoveattributedescription_stddev_samp_order_by.serializer)
      ..add(Gmoveattributedescription_sum_order_by.serializer)
      ..add(Gmoveattributedescription_var_pop_order_by.serializer)
      ..add(Gmoveattributedescription_var_samp_order_by.serializer)
      ..add(Gmoveattributedescription_variance_order_by.serializer)
      ..add(Gmoveattributemap_aggregate_bool_exp.serializer)
      ..add(Gmoveattributemap_aggregate_bool_exp_count.serializer)
      ..add(Gmoveattributemap_aggregate_order_by.serializer)
      ..add(Gmoveattributemap_avg_order_by.serializer)
      ..add(Gmoveattributemap_bool_exp.serializer)
      ..add(Gmoveattributemap_max_order_by.serializer)
      ..add(Gmoveattributemap_min_order_by.serializer)
      ..add(Gmoveattributemap_order_by.serializer)
      ..add(Gmoveattributemap_select_column.serializer)
      ..add(Gmoveattributemap_stddev_order_by.serializer)
      ..add(Gmoveattributemap_stddev_pop_order_by.serializer)
      ..add(Gmoveattributemap_stddev_samp_order_by.serializer)
      ..add(Gmoveattributemap_sum_order_by.serializer)
      ..add(Gmoveattributemap_var_pop_order_by.serializer)
      ..add(Gmoveattributemap_var_samp_order_by.serializer)
      ..add(Gmoveattributemap_variance_order_by.serializer)
      ..add(Gmoveattributename_aggregate_bool_exp.serializer)
      ..add(Gmoveattributename_aggregate_bool_exp_count.serializer)
      ..add(Gmoveattributename_aggregate_order_by.serializer)
      ..add(Gmoveattributename_avg_order_by.serializer)
      ..add(Gmoveattributename_bool_exp.serializer)
      ..add(Gmoveattributename_max_order_by.serializer)
      ..add(Gmoveattributename_min_order_by.serializer)
      ..add(Gmoveattributename_order_by.serializer)
      ..add(Gmoveattributename_select_column.serializer)
      ..add(Gmoveattributename_stddev_order_by.serializer)
      ..add(Gmoveattributename_stddev_pop_order_by.serializer)
      ..add(Gmoveattributename_stddev_samp_order_by.serializer)
      ..add(Gmoveattributename_sum_order_by.serializer)
      ..add(Gmoveattributename_var_pop_order_by.serializer)
      ..add(Gmoveattributename_var_samp_order_by.serializer)
      ..add(Gmoveattributename_variance_order_by.serializer)
      ..add(Gmovebattlestyle_bool_exp.serializer)
      ..add(Gmovebattlestyle_order_by.serializer)
      ..add(Gmovebattlestyle_select_column.serializer)
      ..add(Gmovebattlestylename_aggregate_bool_exp.serializer)
      ..add(Gmovebattlestylename_aggregate_bool_exp_count.serializer)
      ..add(Gmovebattlestylename_aggregate_order_by.serializer)
      ..add(Gmovebattlestylename_avg_order_by.serializer)
      ..add(Gmovebattlestylename_bool_exp.serializer)
      ..add(Gmovebattlestylename_max_order_by.serializer)
      ..add(Gmovebattlestylename_min_order_by.serializer)
      ..add(Gmovebattlestylename_order_by.serializer)
      ..add(Gmovebattlestylename_select_column.serializer)
      ..add(Gmovebattlestylename_stddev_order_by.serializer)
      ..add(Gmovebattlestylename_stddev_pop_order_by.serializer)
      ..add(Gmovebattlestylename_stddev_samp_order_by.serializer)
      ..add(Gmovebattlestylename_sum_order_by.serializer)
      ..add(Gmovebattlestylename_var_pop_order_by.serializer)
      ..add(Gmovebattlestylename_var_samp_order_by.serializer)
      ..add(Gmovebattlestylename_variance_order_by.serializer)
      ..add(Gmovechange_aggregate_bool_exp.serializer)
      ..add(Gmovechange_aggregate_bool_exp_count.serializer)
      ..add(Gmovechange_aggregate_order_by.serializer)
      ..add(Gmovechange_avg_order_by.serializer)
      ..add(Gmovechange_bool_exp.serializer)
      ..add(Gmovechange_max_order_by.serializer)
      ..add(Gmovechange_min_order_by.serializer)
      ..add(Gmovechange_order_by.serializer)
      ..add(Gmovechange_select_column.serializer)
      ..add(Gmovechange_stddev_order_by.serializer)
      ..add(Gmovechange_stddev_pop_order_by.serializer)
      ..add(Gmovechange_stddev_samp_order_by.serializer)
      ..add(Gmovechange_sum_order_by.serializer)
      ..add(Gmovechange_var_pop_order_by.serializer)
      ..add(Gmovechange_var_samp_order_by.serializer)
      ..add(Gmovechange_variance_order_by.serializer)
      ..add(Gmovedamageclass_bool_exp.serializer)
      ..add(Gmovedamageclass_order_by.serializer)
      ..add(Gmovedamageclass_select_column.serializer)
      ..add(Gmovedamageclassdescription_aggregate_bool_exp.serializer)
      ..add(Gmovedamageclassdescription_aggregate_bool_exp_count.serializer)
      ..add(Gmovedamageclassdescription_aggregate_order_by.serializer)
      ..add(Gmovedamageclassdescription_avg_order_by.serializer)
      ..add(Gmovedamageclassdescription_bool_exp.serializer)
      ..add(Gmovedamageclassdescription_max_order_by.serializer)
      ..add(Gmovedamageclassdescription_min_order_by.serializer)
      ..add(Gmovedamageclassdescription_order_by.serializer)
      ..add(Gmovedamageclassdescription_select_column.serializer)
      ..add(Gmovedamageclassdescription_stddev_order_by.serializer)
      ..add(Gmovedamageclassdescription_stddev_pop_order_by.serializer)
      ..add(Gmovedamageclassdescription_stddev_samp_order_by.serializer)
      ..add(Gmovedamageclassdescription_sum_order_by.serializer)
      ..add(Gmovedamageclassdescription_var_pop_order_by.serializer)
      ..add(Gmovedamageclassdescription_var_samp_order_by.serializer)
      ..add(Gmovedamageclassdescription_variance_order_by.serializer)
      ..add(Gmovedamageclassname_aggregate_bool_exp.serializer)
      ..add(Gmovedamageclassname_aggregate_bool_exp_count.serializer)
      ..add(Gmovedamageclassname_aggregate_order_by.serializer)
      ..add(Gmovedamageclassname_avg_order_by.serializer)
      ..add(Gmovedamageclassname_bool_exp.serializer)
      ..add(Gmovedamageclassname_max_order_by.serializer)
      ..add(Gmovedamageclassname_min_order_by.serializer)
      ..add(Gmovedamageclassname_order_by.serializer)
      ..add(Gmovedamageclassname_select_column.serializer)
      ..add(Gmovedamageclassname_stddev_order_by.serializer)
      ..add(Gmovedamageclassname_stddev_pop_order_by.serializer)
      ..add(Gmovedamageclassname_stddev_samp_order_by.serializer)
      ..add(Gmovedamageclassname_sum_order_by.serializer)
      ..add(Gmovedamageclassname_var_pop_order_by.serializer)
      ..add(Gmovedamageclassname_var_samp_order_by.serializer)
      ..add(Gmovedamageclassname_variance_order_by.serializer)
      ..add(Gmoveeffect_bool_exp.serializer)
      ..add(Gmoveeffect_order_by.serializer)
      ..add(Gmoveeffect_select_column.serializer)
      ..add(Gmoveeffectchange_aggregate_bool_exp.serializer)
      ..add(Gmoveeffectchange_aggregate_bool_exp_count.serializer)
      ..add(Gmoveeffectchange_aggregate_order_by.serializer)
      ..add(Gmoveeffectchange_avg_order_by.serializer)
      ..add(Gmoveeffectchange_bool_exp.serializer)
      ..add(Gmoveeffectchange_max_order_by.serializer)
      ..add(Gmoveeffectchange_min_order_by.serializer)
      ..add(Gmoveeffectchange_order_by.serializer)
      ..add(Gmoveeffectchange_select_column.serializer)
      ..add(Gmoveeffectchange_stddev_order_by.serializer)
      ..add(Gmoveeffectchange_stddev_pop_order_by.serializer)
      ..add(Gmoveeffectchange_stddev_samp_order_by.serializer)
      ..add(Gmoveeffectchange_sum_order_by.serializer)
      ..add(Gmoveeffectchange_var_pop_order_by.serializer)
      ..add(Gmoveeffectchange_var_samp_order_by.serializer)
      ..add(Gmoveeffectchange_variance_order_by.serializer)
      ..add(Gmoveeffectchangeeffecttext_aggregate_bool_exp.serializer)
      ..add(Gmoveeffectchangeeffecttext_aggregate_bool_exp_count.serializer)
      ..add(Gmoveeffectchangeeffecttext_aggregate_order_by.serializer)
      ..add(Gmoveeffectchangeeffecttext_avg_order_by.serializer)
      ..add(Gmoveeffectchangeeffecttext_bool_exp.serializer)
      ..add(Gmoveeffectchangeeffecttext_max_order_by.serializer)
      ..add(Gmoveeffectchangeeffecttext_min_order_by.serializer)
      ..add(Gmoveeffectchangeeffecttext_order_by.serializer)
      ..add(Gmoveeffectchangeeffecttext_select_column.serializer)
      ..add(Gmoveeffectchangeeffecttext_stddev_order_by.serializer)
      ..add(Gmoveeffectchangeeffecttext_stddev_pop_order_by.serializer)
      ..add(Gmoveeffectchangeeffecttext_stddev_samp_order_by.serializer)
      ..add(Gmoveeffectchangeeffecttext_sum_order_by.serializer)
      ..add(Gmoveeffectchangeeffecttext_var_pop_order_by.serializer)
      ..add(Gmoveeffectchangeeffecttext_var_samp_order_by.serializer)
      ..add(Gmoveeffectchangeeffecttext_variance_order_by.serializer)
      ..add(Gmoveeffecteffecttext_aggregate_bool_exp.serializer)
      ..add(Gmoveeffecteffecttext_aggregate_bool_exp_count.serializer)
      ..add(Gmoveeffecteffecttext_aggregate_order_by.serializer)
      ..add(Gmoveeffecteffecttext_avg_order_by.serializer)
      ..add(Gmoveeffecteffecttext_bool_exp.serializer)
      ..add(Gmoveeffecteffecttext_max_order_by.serializer)
      ..add(Gmoveeffecteffecttext_min_order_by.serializer)
      ..add(Gmoveeffecteffecttext_order_by.serializer)
      ..add(Gmoveeffecteffecttext_select_column.serializer)
      ..add(Gmoveeffecteffecttext_stddev_order_by.serializer)
      ..add(Gmoveeffecteffecttext_stddev_pop_order_by.serializer)
      ..add(Gmoveeffecteffecttext_stddev_samp_order_by.serializer)
      ..add(Gmoveeffecteffecttext_sum_order_by.serializer)
      ..add(Gmoveeffecteffecttext_var_pop_order_by.serializer)
      ..add(Gmoveeffecteffecttext_var_samp_order_by.serializer)
      ..add(Gmoveeffecteffecttext_variance_order_by.serializer)
      ..add(Gmoveflavortext_aggregate_bool_exp.serializer)
      ..add(Gmoveflavortext_aggregate_bool_exp_count.serializer)
      ..add(Gmoveflavortext_aggregate_order_by.serializer)
      ..add(Gmoveflavortext_avg_order_by.serializer)
      ..add(Gmoveflavortext_bool_exp.serializer)
      ..add(Gmoveflavortext_max_order_by.serializer)
      ..add(Gmoveflavortext_min_order_by.serializer)
      ..add(Gmoveflavortext_order_by.serializer)
      ..add(Gmoveflavortext_select_column.serializer)
      ..add(Gmoveflavortext_stddev_order_by.serializer)
      ..add(Gmoveflavortext_stddev_pop_order_by.serializer)
      ..add(Gmoveflavortext_stddev_samp_order_by.serializer)
      ..add(Gmoveflavortext_sum_order_by.serializer)
      ..add(Gmoveflavortext_var_pop_order_by.serializer)
      ..add(Gmoveflavortext_var_samp_order_by.serializer)
      ..add(Gmoveflavortext_variance_order_by.serializer)
      ..add(Gmovelearnmethod_bool_exp.serializer)
      ..add(Gmovelearnmethod_order_by.serializer)
      ..add(Gmovelearnmethod_select_column.serializer)
      ..add(Gmovelearnmethoddescription_aggregate_bool_exp.serializer)
      ..add(Gmovelearnmethoddescription_aggregate_bool_exp_count.serializer)
      ..add(Gmovelearnmethoddescription_aggregate_order_by.serializer)
      ..add(Gmovelearnmethoddescription_avg_order_by.serializer)
      ..add(Gmovelearnmethoddescription_bool_exp.serializer)
      ..add(Gmovelearnmethoddescription_max_order_by.serializer)
      ..add(Gmovelearnmethoddescription_min_order_by.serializer)
      ..add(Gmovelearnmethoddescription_order_by.serializer)
      ..add(Gmovelearnmethoddescription_select_column.serializer)
      ..add(Gmovelearnmethoddescription_stddev_order_by.serializer)
      ..add(Gmovelearnmethoddescription_stddev_pop_order_by.serializer)
      ..add(Gmovelearnmethoddescription_stddev_samp_order_by.serializer)
      ..add(Gmovelearnmethoddescription_sum_order_by.serializer)
      ..add(Gmovelearnmethoddescription_var_pop_order_by.serializer)
      ..add(Gmovelearnmethoddescription_var_samp_order_by.serializer)
      ..add(Gmovelearnmethoddescription_variance_order_by.serializer)
      ..add(Gmovelearnmethodname_aggregate_bool_exp.serializer)
      ..add(Gmovelearnmethodname_aggregate_bool_exp_count.serializer)
      ..add(Gmovelearnmethodname_aggregate_order_by.serializer)
      ..add(Gmovelearnmethodname_avg_order_by.serializer)
      ..add(Gmovelearnmethodname_bool_exp.serializer)
      ..add(Gmovelearnmethodname_max_order_by.serializer)
      ..add(Gmovelearnmethodname_min_order_by.serializer)
      ..add(Gmovelearnmethodname_order_by.serializer)
      ..add(Gmovelearnmethodname_select_column.serializer)
      ..add(Gmovelearnmethodname_stddev_order_by.serializer)
      ..add(Gmovelearnmethodname_stddev_pop_order_by.serializer)
      ..add(Gmovelearnmethodname_stddev_samp_order_by.serializer)
      ..add(Gmovelearnmethodname_sum_order_by.serializer)
      ..add(Gmovelearnmethodname_var_pop_order_by.serializer)
      ..add(Gmovelearnmethodname_var_samp_order_by.serializer)
      ..add(Gmovelearnmethodname_variance_order_by.serializer)
      ..add(Gmovemeta_aggregate_bool_exp.serializer)
      ..add(Gmovemeta_aggregate_bool_exp_count.serializer)
      ..add(Gmovemeta_aggregate_order_by.serializer)
      ..add(Gmovemeta_avg_order_by.serializer)
      ..add(Gmovemeta_bool_exp.serializer)
      ..add(Gmovemeta_max_order_by.serializer)
      ..add(Gmovemeta_min_order_by.serializer)
      ..add(Gmovemeta_order_by.serializer)
      ..add(Gmovemeta_select_column.serializer)
      ..add(Gmovemeta_stddev_order_by.serializer)
      ..add(Gmovemeta_stddev_pop_order_by.serializer)
      ..add(Gmovemeta_stddev_samp_order_by.serializer)
      ..add(Gmovemeta_sum_order_by.serializer)
      ..add(Gmovemeta_var_pop_order_by.serializer)
      ..add(Gmovemeta_var_samp_order_by.serializer)
      ..add(Gmovemeta_variance_order_by.serializer)
      ..add(Gmovemetaailment_bool_exp.serializer)
      ..add(Gmovemetaailment_order_by.serializer)
      ..add(Gmovemetaailment_select_column.serializer)
      ..add(Gmovemetaailmentname_aggregate_bool_exp.serializer)
      ..add(Gmovemetaailmentname_aggregate_bool_exp_count.serializer)
      ..add(Gmovemetaailmentname_aggregate_order_by.serializer)
      ..add(Gmovemetaailmentname_avg_order_by.serializer)
      ..add(Gmovemetaailmentname_bool_exp.serializer)
      ..add(Gmovemetaailmentname_max_order_by.serializer)
      ..add(Gmovemetaailmentname_min_order_by.serializer)
      ..add(Gmovemetaailmentname_order_by.serializer)
      ..add(Gmovemetaailmentname_select_column.serializer)
      ..add(Gmovemetaailmentname_stddev_order_by.serializer)
      ..add(Gmovemetaailmentname_stddev_pop_order_by.serializer)
      ..add(Gmovemetaailmentname_stddev_samp_order_by.serializer)
      ..add(Gmovemetaailmentname_sum_order_by.serializer)
      ..add(Gmovemetaailmentname_var_pop_order_by.serializer)
      ..add(Gmovemetaailmentname_var_samp_order_by.serializer)
      ..add(Gmovemetaailmentname_variance_order_by.serializer)
      ..add(Gmovemetacategory_bool_exp.serializer)
      ..add(Gmovemetacategory_order_by.serializer)
      ..add(Gmovemetacategory_select_column.serializer)
      ..add(Gmovemetacategorydescription_aggregate_bool_exp.serializer)
      ..add(Gmovemetacategorydescription_aggregate_bool_exp_count.serializer)
      ..add(Gmovemetacategorydescription_aggregate_order_by.serializer)
      ..add(Gmovemetacategorydescription_avg_order_by.serializer)
      ..add(Gmovemetacategorydescription_bool_exp.serializer)
      ..add(Gmovemetacategorydescription_max_order_by.serializer)
      ..add(Gmovemetacategorydescription_min_order_by.serializer)
      ..add(Gmovemetacategorydescription_order_by.serializer)
      ..add(Gmovemetacategorydescription_select_column.serializer)
      ..add(Gmovemetacategorydescription_stddev_order_by.serializer)
      ..add(Gmovemetacategorydescription_stddev_pop_order_by.serializer)
      ..add(Gmovemetacategorydescription_stddev_samp_order_by.serializer)
      ..add(Gmovemetacategorydescription_sum_order_by.serializer)
      ..add(Gmovemetacategorydescription_var_pop_order_by.serializer)
      ..add(Gmovemetacategorydescription_var_samp_order_by.serializer)
      ..add(Gmovemetacategorydescription_variance_order_by.serializer)
      ..add(Gmovemetastatchange_aggregate_bool_exp.serializer)
      ..add(Gmovemetastatchange_aggregate_bool_exp_count.serializer)
      ..add(Gmovemetastatchange_aggregate_order_by.serializer)
      ..add(Gmovemetastatchange_avg_order_by.serializer)
      ..add(Gmovemetastatchange_bool_exp.serializer)
      ..add(Gmovemetastatchange_max_order_by.serializer)
      ..add(Gmovemetastatchange_min_order_by.serializer)
      ..add(Gmovemetastatchange_order_by.serializer)
      ..add(Gmovemetastatchange_select_column.serializer)
      ..add(Gmovemetastatchange_stddev_order_by.serializer)
      ..add(Gmovemetastatchange_stddev_pop_order_by.serializer)
      ..add(Gmovemetastatchange_stddev_samp_order_by.serializer)
      ..add(Gmovemetastatchange_sum_order_by.serializer)
      ..add(Gmovemetastatchange_var_pop_order_by.serializer)
      ..add(Gmovemetastatchange_var_samp_order_by.serializer)
      ..add(Gmovemetastatchange_variance_order_by.serializer)
      ..add(Gmovename_aggregate_bool_exp.serializer)
      ..add(Gmovename_aggregate_bool_exp_count.serializer)
      ..add(Gmovename_aggregate_order_by.serializer)
      ..add(Gmovename_avg_order_by.serializer)
      ..add(Gmovename_bool_exp.serializer)
      ..add(Gmovename_max_order_by.serializer)
      ..add(Gmovename_min_order_by.serializer)
      ..add(Gmovename_order_by.serializer)
      ..add(Gmovename_select_column.serializer)
      ..add(Gmovename_stddev_order_by.serializer)
      ..add(Gmovename_stddev_pop_order_by.serializer)
      ..add(Gmovename_stddev_samp_order_by.serializer)
      ..add(Gmovename_sum_order_by.serializer)
      ..add(Gmovename_var_pop_order_by.serializer)
      ..add(Gmovename_var_samp_order_by.serializer)
      ..add(Gmovename_variance_order_by.serializer)
      ..add(Gmovetarget_bool_exp.serializer)
      ..add(Gmovetarget_order_by.serializer)
      ..add(Gmovetarget_select_column.serializer)
      ..add(Gmovetargetdescription_aggregate_bool_exp.serializer)
      ..add(Gmovetargetdescription_aggregate_bool_exp_count.serializer)
      ..add(Gmovetargetdescription_aggregate_order_by.serializer)
      ..add(Gmovetargetdescription_avg_order_by.serializer)
      ..add(Gmovetargetdescription_bool_exp.serializer)
      ..add(Gmovetargetdescription_max_order_by.serializer)
      ..add(Gmovetargetdescription_min_order_by.serializer)
      ..add(Gmovetargetdescription_order_by.serializer)
      ..add(Gmovetargetdescription_select_column.serializer)
      ..add(Gmovetargetdescription_stddev_order_by.serializer)
      ..add(Gmovetargetdescription_stddev_pop_order_by.serializer)
      ..add(Gmovetargetdescription_stddev_samp_order_by.serializer)
      ..add(Gmovetargetdescription_sum_order_by.serializer)
      ..add(Gmovetargetdescription_var_pop_order_by.serializer)
      ..add(Gmovetargetdescription_var_samp_order_by.serializer)
      ..add(Gmovetargetdescription_variance_order_by.serializer)
      ..add(Gmovetargetname_aggregate_bool_exp.serializer)
      ..add(Gmovetargetname_aggregate_bool_exp_count.serializer)
      ..add(Gmovetargetname_aggregate_order_by.serializer)
      ..add(Gmovetargetname_avg_order_by.serializer)
      ..add(Gmovetargetname_bool_exp.serializer)
      ..add(Gmovetargetname_max_order_by.serializer)
      ..add(Gmovetargetname_min_order_by.serializer)
      ..add(Gmovetargetname_order_by.serializer)
      ..add(Gmovetargetname_select_column.serializer)
      ..add(Gmovetargetname_stddev_order_by.serializer)
      ..add(Gmovetargetname_stddev_pop_order_by.serializer)
      ..add(Gmovetargetname_stddev_samp_order_by.serializer)
      ..add(Gmovetargetname_sum_order_by.serializer)
      ..add(Gmovetargetname_var_pop_order_by.serializer)
      ..add(Gmovetargetname_var_samp_order_by.serializer)
      ..add(Gmovetargetname_variance_order_by.serializer)
      ..add(Gnature_aggregate_bool_exp.serializer)
      ..add(Gnature_aggregate_bool_exp_count.serializer)
      ..add(Gnature_aggregate_order_by.serializer)
      ..add(Gnature_avg_order_by.serializer)
      ..add(Gnature_bool_exp.serializer)
      ..add(Gnature_max_order_by.serializer)
      ..add(Gnature_min_order_by.serializer)
      ..add(Gnature_order_by.serializer)
      ..add(Gnature_select_column.serializer)
      ..add(Gnature_stddev_order_by.serializer)
      ..add(Gnature_stddev_pop_order_by.serializer)
      ..add(Gnature_stddev_samp_order_by.serializer)
      ..add(Gnature_sum_order_by.serializer)
      ..add(Gnature_var_pop_order_by.serializer)
      ..add(Gnature_var_samp_order_by.serializer)
      ..add(Gnature_variance_order_by.serializer)
      ..add(Gnaturebattlestylepreference_aggregate_bool_exp.serializer)
      ..add(Gnaturebattlestylepreference_aggregate_bool_exp_count.serializer)
      ..add(Gnaturebattlestylepreference_aggregate_order_by.serializer)
      ..add(Gnaturebattlestylepreference_avg_order_by.serializer)
      ..add(Gnaturebattlestylepreference_bool_exp.serializer)
      ..add(Gnaturebattlestylepreference_max_order_by.serializer)
      ..add(Gnaturebattlestylepreference_min_order_by.serializer)
      ..add(Gnaturebattlestylepreference_order_by.serializer)
      ..add(Gnaturebattlestylepreference_select_column.serializer)
      ..add(Gnaturebattlestylepreference_stddev_order_by.serializer)
      ..add(Gnaturebattlestylepreference_stddev_pop_order_by.serializer)
      ..add(Gnaturebattlestylepreference_stddev_samp_order_by.serializer)
      ..add(Gnaturebattlestylepreference_sum_order_by.serializer)
      ..add(Gnaturebattlestylepreference_var_pop_order_by.serializer)
      ..add(Gnaturebattlestylepreference_var_samp_order_by.serializer)
      ..add(Gnaturebattlestylepreference_variance_order_by.serializer)
      ..add(Gnaturename_aggregate_bool_exp.serializer)
      ..add(Gnaturename_aggregate_bool_exp_count.serializer)
      ..add(Gnaturename_aggregate_order_by.serializer)
      ..add(Gnaturename_avg_order_by.serializer)
      ..add(Gnaturename_bool_exp.serializer)
      ..add(Gnaturename_max_order_by.serializer)
      ..add(Gnaturename_min_order_by.serializer)
      ..add(Gnaturename_order_by.serializer)
      ..add(Gnaturename_select_column.serializer)
      ..add(Gnaturename_stddev_order_by.serializer)
      ..add(Gnaturename_stddev_pop_order_by.serializer)
      ..add(Gnaturename_stddev_samp_order_by.serializer)
      ..add(Gnaturename_sum_order_by.serializer)
      ..add(Gnaturename_var_pop_order_by.serializer)
      ..add(Gnaturename_var_samp_order_by.serializer)
      ..add(Gnaturename_variance_order_by.serializer)
      ..add(Gnaturepokeathlonstat_aggregate_bool_exp.serializer)
      ..add(Gnaturepokeathlonstat_aggregate_bool_exp_count.serializer)
      ..add(Gnaturepokeathlonstat_aggregate_order_by.serializer)
      ..add(Gnaturepokeathlonstat_avg_order_by.serializer)
      ..add(Gnaturepokeathlonstat_bool_exp.serializer)
      ..add(Gnaturepokeathlonstat_max_order_by.serializer)
      ..add(Gnaturepokeathlonstat_min_order_by.serializer)
      ..add(Gnaturepokeathlonstat_order_by.serializer)
      ..add(Gnaturepokeathlonstat_select_column.serializer)
      ..add(Gnaturepokeathlonstat_stddev_order_by.serializer)
      ..add(Gnaturepokeathlonstat_stddev_pop_order_by.serializer)
      ..add(Gnaturepokeathlonstat_stddev_samp_order_by.serializer)
      ..add(Gnaturepokeathlonstat_sum_order_by.serializer)
      ..add(Gnaturepokeathlonstat_var_pop_order_by.serializer)
      ..add(Gnaturepokeathlonstat_var_samp_order_by.serializer)
      ..add(Gnaturepokeathlonstat_variance_order_by.serializer)
      ..add(Gorder_by.serializer)
      ..add(Gpalpark_aggregate_bool_exp.serializer)
      ..add(Gpalpark_aggregate_bool_exp_count.serializer)
      ..add(Gpalpark_aggregate_order_by.serializer)
      ..add(Gpalpark_avg_order_by.serializer)
      ..add(Gpalpark_bool_exp.serializer)
      ..add(Gpalpark_max_order_by.serializer)
      ..add(Gpalpark_min_order_by.serializer)
      ..add(Gpalpark_order_by.serializer)
      ..add(Gpalpark_select_column.serializer)
      ..add(Gpalpark_stddev_order_by.serializer)
      ..add(Gpalpark_stddev_pop_order_by.serializer)
      ..add(Gpalpark_stddev_samp_order_by.serializer)
      ..add(Gpalpark_sum_order_by.serializer)
      ..add(Gpalpark_var_pop_order_by.serializer)
      ..add(Gpalpark_var_samp_order_by.serializer)
      ..add(Gpalpark_variance_order_by.serializer)
      ..add(Gpalparkarea_bool_exp.serializer)
      ..add(Gpalparkarea_order_by.serializer)
      ..add(Gpalparkarea_select_column.serializer)
      ..add(Gpalparkareaname_aggregate_bool_exp.serializer)
      ..add(Gpalparkareaname_aggregate_bool_exp_count.serializer)
      ..add(Gpalparkareaname_aggregate_order_by.serializer)
      ..add(Gpalparkareaname_avg_order_by.serializer)
      ..add(Gpalparkareaname_bool_exp.serializer)
      ..add(Gpalparkareaname_max_order_by.serializer)
      ..add(Gpalparkareaname_min_order_by.serializer)
      ..add(Gpalparkareaname_order_by.serializer)
      ..add(Gpalparkareaname_select_column.serializer)
      ..add(Gpalparkareaname_stddev_order_by.serializer)
      ..add(Gpalparkareaname_stddev_pop_order_by.serializer)
      ..add(Gpalparkareaname_stddev_samp_order_by.serializer)
      ..add(Gpalparkareaname_sum_order_by.serializer)
      ..add(Gpalparkareaname_var_pop_order_by.serializer)
      ..add(Gpalparkareaname_var_samp_order_by.serializer)
      ..add(Gpalparkareaname_variance_order_by.serializer)
      ..add(Gpokeathlonstat_bool_exp.serializer)
      ..add(Gpokeathlonstat_order_by.serializer)
      ..add(Gpokeathlonstat_select_column.serializer)
      ..add(Gpokeathlonstatname_aggregate_bool_exp.serializer)
      ..add(Gpokeathlonstatname_aggregate_bool_exp_count.serializer)
      ..add(Gpokeathlonstatname_aggregate_order_by.serializer)
      ..add(Gpokeathlonstatname_avg_order_by.serializer)
      ..add(Gpokeathlonstatname_bool_exp.serializer)
      ..add(Gpokeathlonstatname_max_order_by.serializer)
      ..add(Gpokeathlonstatname_min_order_by.serializer)
      ..add(Gpokeathlonstatname_order_by.serializer)
      ..add(Gpokeathlonstatname_select_column.serializer)
      ..add(Gpokeathlonstatname_stddev_order_by.serializer)
      ..add(Gpokeathlonstatname_stddev_pop_order_by.serializer)
      ..add(Gpokeathlonstatname_stddev_samp_order_by.serializer)
      ..add(Gpokeathlonstatname_sum_order_by.serializer)
      ..add(Gpokeathlonstatname_var_pop_order_by.serializer)
      ..add(Gpokeathlonstatname_var_samp_order_by.serializer)
      ..add(Gpokeathlonstatname_variance_order_by.serializer)
      ..add(Gpokedex_aggregate_bool_exp.serializer)
      ..add(Gpokedex_aggregate_bool_exp_bool_and.serializer)
      ..add(Gpokedex_aggregate_bool_exp_bool_or.serializer)
      ..add(Gpokedex_aggregate_bool_exp_count.serializer)
      ..add(Gpokedex_aggregate_order_by.serializer)
      ..add(Gpokedex_avg_order_by.serializer)
      ..add(Gpokedex_bool_exp.serializer)
      ..add(Gpokedex_max_order_by.serializer)
      ..add(Gpokedex_min_order_by.serializer)
      ..add(Gpokedex_order_by.serializer)
      ..add(Gpokedex_select_column.serializer)
      ..add(
          Gpokedex_select_column_pokedex_aggregate_bool_exp_bool_and_arguments_columns
              .serializer)
      ..add(
          Gpokedex_select_column_pokedex_aggregate_bool_exp_bool_or_arguments_columns
              .serializer)
      ..add(Gpokedex_stddev_order_by.serializer)
      ..add(Gpokedex_stddev_pop_order_by.serializer)
      ..add(Gpokedex_stddev_samp_order_by.serializer)
      ..add(Gpokedex_sum_order_by.serializer)
      ..add(Gpokedex_var_pop_order_by.serializer)
      ..add(Gpokedex_var_samp_order_by.serializer)
      ..add(Gpokedex_variance_order_by.serializer)
      ..add(Gpokedexdescription_aggregate_bool_exp.serializer)
      ..add(Gpokedexdescription_aggregate_bool_exp_count.serializer)
      ..add(Gpokedexdescription_aggregate_order_by.serializer)
      ..add(Gpokedexdescription_avg_order_by.serializer)
      ..add(Gpokedexdescription_bool_exp.serializer)
      ..add(Gpokedexdescription_max_order_by.serializer)
      ..add(Gpokedexdescription_min_order_by.serializer)
      ..add(Gpokedexdescription_order_by.serializer)
      ..add(Gpokedexdescription_select_column.serializer)
      ..add(Gpokedexdescription_stddev_order_by.serializer)
      ..add(Gpokedexdescription_stddev_pop_order_by.serializer)
      ..add(Gpokedexdescription_stddev_samp_order_by.serializer)
      ..add(Gpokedexdescription_sum_order_by.serializer)
      ..add(Gpokedexdescription_var_pop_order_by.serializer)
      ..add(Gpokedexdescription_var_samp_order_by.serializer)
      ..add(Gpokedexdescription_variance_order_by.serializer)
      ..add(Gpokedexname_aggregate_bool_exp.serializer)
      ..add(Gpokedexname_aggregate_bool_exp_count.serializer)
      ..add(Gpokedexname_aggregate_order_by.serializer)
      ..add(Gpokedexname_avg_order_by.serializer)
      ..add(Gpokedexname_bool_exp.serializer)
      ..add(Gpokedexname_max_order_by.serializer)
      ..add(Gpokedexname_min_order_by.serializer)
      ..add(Gpokedexname_order_by.serializer)
      ..add(Gpokedexname_select_column.serializer)
      ..add(Gpokedexname_stddev_order_by.serializer)
      ..add(Gpokedexname_stddev_pop_order_by.serializer)
      ..add(Gpokedexname_stddev_samp_order_by.serializer)
      ..add(Gpokedexname_sum_order_by.serializer)
      ..add(Gpokedexname_var_pop_order_by.serializer)
      ..add(Gpokedexname_var_samp_order_by.serializer)
      ..add(Gpokedexname_variance_order_by.serializer)
      ..add(Gpokedexversiongroup_aggregate_bool_exp.serializer)
      ..add(Gpokedexversiongroup_aggregate_bool_exp_count.serializer)
      ..add(Gpokedexversiongroup_aggregate_order_by.serializer)
      ..add(Gpokedexversiongroup_avg_order_by.serializer)
      ..add(Gpokedexversiongroup_bool_exp.serializer)
      ..add(Gpokedexversiongroup_max_order_by.serializer)
      ..add(Gpokedexversiongroup_min_order_by.serializer)
      ..add(Gpokedexversiongroup_order_by.serializer)
      ..add(Gpokedexversiongroup_select_column.serializer)
      ..add(Gpokedexversiongroup_stddev_order_by.serializer)
      ..add(Gpokedexversiongroup_stddev_pop_order_by.serializer)
      ..add(Gpokedexversiongroup_stddev_samp_order_by.serializer)
      ..add(Gpokedexversiongroup_sum_order_by.serializer)
      ..add(Gpokedexversiongroup_var_pop_order_by.serializer)
      ..add(Gpokedexversiongroup_var_samp_order_by.serializer)
      ..add(Gpokedexversiongroup_variance_order_by.serializer)
      ..add(Gpokemon_aggregate_bool_exp.serializer)
      ..add(Gpokemon_aggregate_bool_exp_bool_and.serializer)
      ..add(Gpokemon_aggregate_bool_exp_bool_or.serializer)
      ..add(Gpokemon_aggregate_bool_exp_count.serializer)
      ..add(Gpokemon_aggregate_order_by.serializer)
      ..add(Gpokemon_avg_order_by.serializer)
      ..add(Gpokemon_bool_exp.serializer)
      ..add(Gpokemon_max_order_by.serializer)
      ..add(Gpokemon_min_order_by.serializer)
      ..add(Gpokemon_order_by.serializer)
      ..add(Gpokemon_select_column.serializer)
      ..add(
          Gpokemon_select_column_pokemon_aggregate_bool_exp_bool_and_arguments_columns
              .serializer)
      ..add(
          Gpokemon_select_column_pokemon_aggregate_bool_exp_bool_or_arguments_columns
              .serializer)
      ..add(Gpokemon_stddev_order_by.serializer)
      ..add(Gpokemon_stddev_pop_order_by.serializer)
      ..add(Gpokemon_stddev_samp_order_by.serializer)
      ..add(Gpokemon_sum_order_by.serializer)
      ..add(Gpokemon_var_pop_order_by.serializer)
      ..add(Gpokemon_var_samp_order_by.serializer)
      ..add(Gpokemon_variance_order_by.serializer)
      ..add(Gpokemonability_aggregate_bool_exp.serializer)
      ..add(Gpokemonability_aggregate_bool_exp_bool_and.serializer)
      ..add(Gpokemonability_aggregate_bool_exp_bool_or.serializer)
      ..add(Gpokemonability_aggregate_bool_exp_count.serializer)
      ..add(Gpokemonability_aggregate_order_by.serializer)
      ..add(Gpokemonability_avg_order_by.serializer)
      ..add(Gpokemonability_bool_exp.serializer)
      ..add(Gpokemonability_max_order_by.serializer)
      ..add(Gpokemonability_min_order_by.serializer)
      ..add(Gpokemonability_order_by.serializer)
      ..add(Gpokemonability_select_column.serializer)
      ..add(
          Gpokemonability_select_column_pokemonability_aggregate_bool_exp_bool_and_arguments_columns
              .serializer)
      ..add(
          Gpokemonability_select_column_pokemonability_aggregate_bool_exp_bool_or_arguments_columns
              .serializer)
      ..add(Gpokemonability_stddev_order_by.serializer)
      ..add(Gpokemonability_stddev_pop_order_by.serializer)
      ..add(Gpokemonability_stddev_samp_order_by.serializer)
      ..add(Gpokemonability_sum_order_by.serializer)
      ..add(Gpokemonability_var_pop_order_by.serializer)
      ..add(Gpokemonability_var_samp_order_by.serializer)
      ..add(Gpokemonability_variance_order_by.serializer)
      ..add(Gpokemonabilitypast_aggregate_bool_exp.serializer)
      ..add(Gpokemonabilitypast_aggregate_bool_exp_bool_and.serializer)
      ..add(Gpokemonabilitypast_aggregate_bool_exp_bool_or.serializer)
      ..add(Gpokemonabilitypast_aggregate_bool_exp_count.serializer)
      ..add(Gpokemonabilitypast_aggregate_order_by.serializer)
      ..add(Gpokemonabilitypast_avg_order_by.serializer)
      ..add(Gpokemonabilitypast_bool_exp.serializer)
      ..add(Gpokemonabilitypast_max_order_by.serializer)
      ..add(Gpokemonabilitypast_min_order_by.serializer)
      ..add(Gpokemonabilitypast_order_by.serializer)
      ..add(Gpokemonabilitypast_select_column.serializer)
      ..add(
          Gpokemonabilitypast_select_column_pokemonabilitypast_aggregate_bool_exp_bool_and_arguments_columns
              .serializer)
      ..add(
          Gpokemonabilitypast_select_column_pokemonabilitypast_aggregate_bool_exp_bool_or_arguments_columns
              .serializer)
      ..add(Gpokemonabilitypast_stddev_order_by.serializer)
      ..add(Gpokemonabilitypast_stddev_pop_order_by.serializer)
      ..add(Gpokemonabilitypast_stddev_samp_order_by.serializer)
      ..add(Gpokemonabilitypast_sum_order_by.serializer)
      ..add(Gpokemonabilitypast_var_pop_order_by.serializer)
      ..add(Gpokemonabilitypast_var_samp_order_by.serializer)
      ..add(Gpokemonabilitypast_variance_order_by.serializer)
      ..add(Gpokemoncolor_bool_exp.serializer)
      ..add(Gpokemoncolor_order_by.serializer)
      ..add(Gpokemoncolor_select_column.serializer)
      ..add(Gpokemoncolorname_aggregate_bool_exp.serializer)
      ..add(Gpokemoncolorname_aggregate_bool_exp_count.serializer)
      ..add(Gpokemoncolorname_aggregate_order_by.serializer)
      ..add(Gpokemoncolorname_avg_order_by.serializer)
      ..add(Gpokemoncolorname_bool_exp.serializer)
      ..add(Gpokemoncolorname_max_order_by.serializer)
      ..add(Gpokemoncolorname_min_order_by.serializer)
      ..add(Gpokemoncolorname_order_by.serializer)
      ..add(Gpokemoncolorname_select_column.serializer)
      ..add(Gpokemoncolorname_stddev_order_by.serializer)
      ..add(Gpokemoncolorname_stddev_pop_order_by.serializer)
      ..add(Gpokemoncolorname_stddev_samp_order_by.serializer)
      ..add(Gpokemoncolorname_sum_order_by.serializer)
      ..add(Gpokemoncolorname_var_pop_order_by.serializer)
      ..add(Gpokemoncolorname_var_samp_order_by.serializer)
      ..add(Gpokemoncolorname_variance_order_by.serializer)
      ..add(Gpokemoncries_aggregate_bool_exp.serializer)
      ..add(Gpokemoncries_aggregate_bool_exp_count.serializer)
      ..add(Gpokemoncries_aggregate_order_by.serializer)
      ..add(Gpokemoncries_avg_order_by.serializer)
      ..add(Gpokemoncries_bool_exp.serializer)
      ..add(Gpokemoncries_max_order_by.serializer)
      ..add(Gpokemoncries_min_order_by.serializer)
      ..add(Gpokemoncries_order_by.serializer)
      ..add(Gpokemoncries_select_column.serializer)
      ..add(Gpokemoncries_stddev_order_by.serializer)
      ..add(Gpokemoncries_stddev_pop_order_by.serializer)
      ..add(Gpokemoncries_stddev_samp_order_by.serializer)
      ..add(Gpokemoncries_sum_order_by.serializer)
      ..add(Gpokemoncries_var_pop_order_by.serializer)
      ..add(Gpokemoncries_var_samp_order_by.serializer)
      ..add(Gpokemoncries_variance_order_by.serializer)
      ..add(Gpokemondexnumber_aggregate_bool_exp.serializer)
      ..add(Gpokemondexnumber_aggregate_bool_exp_count.serializer)
      ..add(Gpokemondexnumber_aggregate_order_by.serializer)
      ..add(Gpokemondexnumber_avg_order_by.serializer)
      ..add(Gpokemondexnumber_bool_exp.serializer)
      ..add(Gpokemondexnumber_max_order_by.serializer)
      ..add(Gpokemondexnumber_min_order_by.serializer)
      ..add(Gpokemondexnumber_order_by.serializer)
      ..add(Gpokemondexnumber_select_column.serializer)
      ..add(Gpokemondexnumber_stddev_order_by.serializer)
      ..add(Gpokemondexnumber_stddev_pop_order_by.serializer)
      ..add(Gpokemondexnumber_stddev_samp_order_by.serializer)
      ..add(Gpokemondexnumber_sum_order_by.serializer)
      ..add(Gpokemondexnumber_var_pop_order_by.serializer)
      ..add(Gpokemondexnumber_var_samp_order_by.serializer)
      ..add(Gpokemondexnumber_variance_order_by.serializer)
      ..add(Gpokemonegggroup_aggregate_bool_exp.serializer)
      ..add(Gpokemonegggroup_aggregate_bool_exp_count.serializer)
      ..add(Gpokemonegggroup_aggregate_order_by.serializer)
      ..add(Gpokemonegggroup_avg_order_by.serializer)
      ..add(Gpokemonegggroup_bool_exp.serializer)
      ..add(Gpokemonegggroup_max_order_by.serializer)
      ..add(Gpokemonegggroup_min_order_by.serializer)
      ..add(Gpokemonegggroup_order_by.serializer)
      ..add(Gpokemonegggroup_select_column.serializer)
      ..add(Gpokemonegggroup_stddev_order_by.serializer)
      ..add(Gpokemonegggroup_stddev_pop_order_by.serializer)
      ..add(Gpokemonegggroup_stddev_samp_order_by.serializer)
      ..add(Gpokemonegggroup_sum_order_by.serializer)
      ..add(Gpokemonegggroup_var_pop_order_by.serializer)
      ..add(Gpokemonegggroup_var_samp_order_by.serializer)
      ..add(Gpokemonegggroup_variance_order_by.serializer)
      ..add(Gpokemonevolution_aggregate_bool_exp.serializer)
      ..add(Gpokemonevolution_aggregate_bool_exp_avg.serializer)
      ..add(Gpokemonevolution_aggregate_bool_exp_bool_and.serializer)
      ..add(Gpokemonevolution_aggregate_bool_exp_bool_or.serializer)
      ..add(Gpokemonevolution_aggregate_bool_exp_corr.serializer)
      ..add(Gpokemonevolution_aggregate_bool_exp_corr_arguments.serializer)
      ..add(Gpokemonevolution_aggregate_bool_exp_count.serializer)
      ..add(Gpokemonevolution_aggregate_bool_exp_covar_samp.serializer)
      ..add(
          Gpokemonevolution_aggregate_bool_exp_covar_samp_arguments.serializer)
      ..add(Gpokemonevolution_aggregate_bool_exp_max.serializer)
      ..add(Gpokemonevolution_aggregate_bool_exp_min.serializer)
      ..add(Gpokemonevolution_aggregate_bool_exp_stddev_samp.serializer)
      ..add(Gpokemonevolution_aggregate_bool_exp_sum.serializer)
      ..add(Gpokemonevolution_aggregate_bool_exp_var_samp.serializer)
      ..add(Gpokemonevolution_aggregate_order_by.serializer)
      ..add(Gpokemonevolution_avg_order_by.serializer)
      ..add(Gpokemonevolution_bool_exp.serializer)
      ..add(Gpokemonevolution_max_order_by.serializer)
      ..add(Gpokemonevolution_min_order_by.serializer)
      ..add(Gpokemonevolution_order_by.serializer)
      ..add(Gpokemonevolution_select_column.serializer)
      ..add(
          Gpokemonevolution_select_column_pokemonevolution_aggregate_bool_exp_avg_arguments_columns
              .serializer)
      ..add(
          Gpokemonevolution_select_column_pokemonevolution_aggregate_bool_exp_bool_and_arguments_columns
              .serializer)
      ..add(
          Gpokemonevolution_select_column_pokemonevolution_aggregate_bool_exp_bool_or_arguments_columns
              .serializer)
      ..add(
          Gpokemonevolution_select_column_pokemonevolution_aggregate_bool_exp_corr_arguments_columns
              .serializer)
      ..add(
          Gpokemonevolution_select_column_pokemonevolution_aggregate_bool_exp_covar_samp_arguments_columns
              .serializer)
      ..add(
          Gpokemonevolution_select_column_pokemonevolution_aggregate_bool_exp_max_arguments_columns
              .serializer)
      ..add(
          Gpokemonevolution_select_column_pokemonevolution_aggregate_bool_exp_min_arguments_columns
              .serializer)
      ..add(
          Gpokemonevolution_select_column_pokemonevolution_aggregate_bool_exp_stddev_samp_arguments_columns
              .serializer)
      ..add(
          Gpokemonevolution_select_column_pokemonevolution_aggregate_bool_exp_sum_arguments_columns
              .serializer)
      ..add(
          Gpokemonevolution_select_column_pokemonevolution_aggregate_bool_exp_var_samp_arguments_columns
              .serializer)
      ..add(Gpokemonevolution_stddev_order_by.serializer)
      ..add(Gpokemonevolution_stddev_pop_order_by.serializer)
      ..add(Gpokemonevolution_stddev_samp_order_by.serializer)
      ..add(Gpokemonevolution_sum_order_by.serializer)
      ..add(Gpokemonevolution_var_pop_order_by.serializer)
      ..add(Gpokemonevolution_var_samp_order_by.serializer)
      ..add(Gpokemonevolution_variance_order_by.serializer)
      ..add(Gpokemonform_aggregate_bool_exp.serializer)
      ..add(Gpokemonform_aggregate_bool_exp_bool_and.serializer)
      ..add(Gpokemonform_aggregate_bool_exp_bool_or.serializer)
      ..add(Gpokemonform_aggregate_bool_exp_count.serializer)
      ..add(Gpokemonform_aggregate_order_by.serializer)
      ..add(Gpokemonform_avg_order_by.serializer)
      ..add(Gpokemonform_bool_exp.serializer)
      ..add(Gpokemonform_max_order_by.serializer)
      ..add(Gpokemonform_min_order_by.serializer)
      ..add(Gpokemonform_order_by.serializer)
      ..add(Gpokemonform_select_column.serializer)
      ..add(
          Gpokemonform_select_column_pokemonform_aggregate_bool_exp_bool_and_arguments_columns
              .serializer)
      ..add(
          Gpokemonform_select_column_pokemonform_aggregate_bool_exp_bool_or_arguments_columns
              .serializer)
      ..add(Gpokemonform_stddev_order_by.serializer)
      ..add(Gpokemonform_stddev_pop_order_by.serializer)
      ..add(Gpokemonform_stddev_samp_order_by.serializer)
      ..add(Gpokemonform_sum_order_by.serializer)
      ..add(Gpokemonform_var_pop_order_by.serializer)
      ..add(Gpokemonform_var_samp_order_by.serializer)
      ..add(Gpokemonform_variance_order_by.serializer)
      ..add(Gpokemonformcondition_aggregate_bool_exp.serializer)
      ..add(Gpokemonformcondition_aggregate_bool_exp_count.serializer)
      ..add(Gpokemonformcondition_aggregate_order_by.serializer)
      ..add(Gpokemonformcondition_avg_order_by.serializer)
      ..add(Gpokemonformcondition_bool_exp.serializer)
      ..add(Gpokemonformcondition_max_order_by.serializer)
      ..add(Gpokemonformcondition_min_order_by.serializer)
      ..add(Gpokemonformcondition_order_by.serializer)
      ..add(Gpokemonformcondition_select_column.serializer)
      ..add(Gpokemonformcondition_stddev_order_by.serializer)
      ..add(Gpokemonformcondition_stddev_pop_order_by.serializer)
      ..add(Gpokemonformcondition_stddev_samp_order_by.serializer)
      ..add(Gpokemonformcondition_sum_order_by.serializer)
      ..add(Gpokemonformcondition_var_pop_order_by.serializer)
      ..add(Gpokemonformcondition_var_samp_order_by.serializer)
      ..add(Gpokemonformcondition_variance_order_by.serializer)
      ..add(Gpokemonformflavortext_aggregate_bool_exp.serializer)
      ..add(Gpokemonformflavortext_aggregate_bool_exp_count.serializer)
      ..add(Gpokemonformflavortext_aggregate_order_by.serializer)
      ..add(Gpokemonformflavortext_avg_order_by.serializer)
      ..add(Gpokemonformflavortext_bool_exp.serializer)
      ..add(Gpokemonformflavortext_max_order_by.serializer)
      ..add(Gpokemonformflavortext_min_order_by.serializer)
      ..add(Gpokemonformflavortext_order_by.serializer)
      ..add(Gpokemonformflavortext_select_column.serializer)
      ..add(Gpokemonformflavortext_stddev_order_by.serializer)
      ..add(Gpokemonformflavortext_stddev_pop_order_by.serializer)
      ..add(Gpokemonformflavortext_stddev_samp_order_by.serializer)
      ..add(Gpokemonformflavortext_sum_order_by.serializer)
      ..add(Gpokemonformflavortext_var_pop_order_by.serializer)
      ..add(Gpokemonformflavortext_var_samp_order_by.serializer)
      ..add(Gpokemonformflavortext_variance_order_by.serializer)
      ..add(Gpokemonformgeneration_aggregate_bool_exp.serializer)
      ..add(Gpokemonformgeneration_aggregate_bool_exp_count.serializer)
      ..add(Gpokemonformgeneration_aggregate_order_by.serializer)
      ..add(Gpokemonformgeneration_avg_order_by.serializer)
      ..add(Gpokemonformgeneration_bool_exp.serializer)
      ..add(Gpokemonformgeneration_max_order_by.serializer)
      ..add(Gpokemonformgeneration_min_order_by.serializer)
      ..add(Gpokemonformgeneration_order_by.serializer)
      ..add(Gpokemonformgeneration_select_column.serializer)
      ..add(Gpokemonformgeneration_stddev_order_by.serializer)
      ..add(Gpokemonformgeneration_stddev_pop_order_by.serializer)
      ..add(Gpokemonformgeneration_stddev_samp_order_by.serializer)
      ..add(Gpokemonformgeneration_sum_order_by.serializer)
      ..add(Gpokemonformgeneration_var_pop_order_by.serializer)
      ..add(Gpokemonformgeneration_var_samp_order_by.serializer)
      ..add(Gpokemonformgeneration_variance_order_by.serializer)
      ..add(Gpokemonformname_aggregate_bool_exp.serializer)
      ..add(Gpokemonformname_aggregate_bool_exp_count.serializer)
      ..add(Gpokemonformname_aggregate_order_by.serializer)
      ..add(Gpokemonformname_avg_order_by.serializer)
      ..add(Gpokemonformname_bool_exp.serializer)
      ..add(Gpokemonformname_max_order_by.serializer)
      ..add(Gpokemonformname_min_order_by.serializer)
      ..add(Gpokemonformname_order_by.serializer)
      ..add(Gpokemonformname_select_column.serializer)
      ..add(Gpokemonformname_stddev_order_by.serializer)
      ..add(Gpokemonformname_stddev_pop_order_by.serializer)
      ..add(Gpokemonformname_stddev_samp_order_by.serializer)
      ..add(Gpokemonformname_sum_order_by.serializer)
      ..add(Gpokemonformname_var_pop_order_by.serializer)
      ..add(Gpokemonformname_var_samp_order_by.serializer)
      ..add(Gpokemonformname_variance_order_by.serializer)
      ..add(Gpokemonformsprites_aggregate_bool_exp.serializer)
      ..add(Gpokemonformsprites_aggregate_bool_exp_count.serializer)
      ..add(Gpokemonformsprites_aggregate_order_by.serializer)
      ..add(Gpokemonformsprites_avg_order_by.serializer)
      ..add(Gpokemonformsprites_bool_exp.serializer)
      ..add(Gpokemonformsprites_max_order_by.serializer)
      ..add(Gpokemonformsprites_min_order_by.serializer)
      ..add(Gpokemonformsprites_order_by.serializer)
      ..add(Gpokemonformsprites_select_column.serializer)
      ..add(Gpokemonformsprites_stddev_order_by.serializer)
      ..add(Gpokemonformsprites_stddev_pop_order_by.serializer)
      ..add(Gpokemonformsprites_stddev_samp_order_by.serializer)
      ..add(Gpokemonformsprites_sum_order_by.serializer)
      ..add(Gpokemonformsprites_var_pop_order_by.serializer)
      ..add(Gpokemonformsprites_var_samp_order_by.serializer)
      ..add(Gpokemonformsprites_variance_order_by.serializer)
      ..add(Gpokemonformtrigger_bool_exp.serializer)
      ..add(Gpokemonformtrigger_order_by.serializer)
      ..add(Gpokemonformtrigger_select_column.serializer)
      ..add(Gpokemonformtype_aggregate_bool_exp.serializer)
      ..add(Gpokemonformtype_aggregate_bool_exp_count.serializer)
      ..add(Gpokemonformtype_aggregate_order_by.serializer)
      ..add(Gpokemonformtype_avg_order_by.serializer)
      ..add(Gpokemonformtype_bool_exp.serializer)
      ..add(Gpokemonformtype_max_order_by.serializer)
      ..add(Gpokemonformtype_min_order_by.serializer)
      ..add(Gpokemonformtype_order_by.serializer)
      ..add(Gpokemonformtype_select_column.serializer)
      ..add(Gpokemonformtype_stddev_order_by.serializer)
      ..add(Gpokemonformtype_stddev_pop_order_by.serializer)
      ..add(Gpokemonformtype_stddev_samp_order_by.serializer)
      ..add(Gpokemonformtype_sum_order_by.serializer)
      ..add(Gpokemonformtype_var_pop_order_by.serializer)
      ..add(Gpokemonformtype_var_samp_order_by.serializer)
      ..add(Gpokemonformtype_variance_order_by.serializer)
      ..add(Gpokemongameindex_aggregate_bool_exp.serializer)
      ..add(Gpokemongameindex_aggregate_bool_exp_count.serializer)
      ..add(Gpokemongameindex_aggregate_order_by.serializer)
      ..add(Gpokemongameindex_avg_order_by.serializer)
      ..add(Gpokemongameindex_bool_exp.serializer)
      ..add(Gpokemongameindex_max_order_by.serializer)
      ..add(Gpokemongameindex_min_order_by.serializer)
      ..add(Gpokemongameindex_order_by.serializer)
      ..add(Gpokemongameindex_select_column.serializer)
      ..add(Gpokemongameindex_stddev_order_by.serializer)
      ..add(Gpokemongameindex_stddev_pop_order_by.serializer)
      ..add(Gpokemongameindex_stddev_samp_order_by.serializer)
      ..add(Gpokemongameindex_sum_order_by.serializer)
      ..add(Gpokemongameindex_var_pop_order_by.serializer)
      ..add(Gpokemongameindex_var_samp_order_by.serializer)
      ..add(Gpokemongameindex_variance_order_by.serializer)
      ..add(Gpokemonhabitat_bool_exp.serializer)
      ..add(Gpokemonhabitat_order_by.serializer)
      ..add(Gpokemonhabitat_select_column.serializer)
      ..add(Gpokemonhabitatname_aggregate_bool_exp.serializer)
      ..add(Gpokemonhabitatname_aggregate_bool_exp_count.serializer)
      ..add(Gpokemonhabitatname_aggregate_order_by.serializer)
      ..add(Gpokemonhabitatname_avg_order_by.serializer)
      ..add(Gpokemonhabitatname_bool_exp.serializer)
      ..add(Gpokemonhabitatname_max_order_by.serializer)
      ..add(Gpokemonhabitatname_min_order_by.serializer)
      ..add(Gpokemonhabitatname_order_by.serializer)
      ..add(Gpokemonhabitatname_select_column.serializer)
      ..add(Gpokemonhabitatname_stddev_order_by.serializer)
      ..add(Gpokemonhabitatname_stddev_pop_order_by.serializer)
      ..add(Gpokemonhabitatname_stddev_samp_order_by.serializer)
      ..add(Gpokemonhabitatname_sum_order_by.serializer)
      ..add(Gpokemonhabitatname_var_pop_order_by.serializer)
      ..add(Gpokemonhabitatname_var_samp_order_by.serializer)
      ..add(Gpokemonhabitatname_variance_order_by.serializer)
      ..add(Gpokemonitem_aggregate_bool_exp.serializer)
      ..add(Gpokemonitem_aggregate_bool_exp_count.serializer)
      ..add(Gpokemonitem_aggregate_order_by.serializer)
      ..add(Gpokemonitem_avg_order_by.serializer)
      ..add(Gpokemonitem_bool_exp.serializer)
      ..add(Gpokemonitem_max_order_by.serializer)
      ..add(Gpokemonitem_min_order_by.serializer)
      ..add(Gpokemonitem_order_by.serializer)
      ..add(Gpokemonitem_select_column.serializer)
      ..add(Gpokemonitem_stddev_order_by.serializer)
      ..add(Gpokemonitem_stddev_pop_order_by.serializer)
      ..add(Gpokemonitem_stddev_samp_order_by.serializer)
      ..add(Gpokemonitem_sum_order_by.serializer)
      ..add(Gpokemonitem_var_pop_order_by.serializer)
      ..add(Gpokemonitem_var_samp_order_by.serializer)
      ..add(Gpokemonitem_variance_order_by.serializer)
      ..add(Gpokemonmove_aggregate_bool_exp.serializer)
      ..add(Gpokemonmove_aggregate_bool_exp_count.serializer)
      ..add(Gpokemonmove_aggregate_order_by.serializer)
      ..add(Gpokemonmove_avg_order_by.serializer)
      ..add(Gpokemonmove_bool_exp.serializer)
      ..add(Gpokemonmove_max_order_by.serializer)
      ..add(Gpokemonmove_min_order_by.serializer)
      ..add(Gpokemonmove_order_by.serializer)
      ..add(Gpokemonmove_select_column.serializer)
      ..add(Gpokemonmove_stddev_order_by.serializer)
      ..add(Gpokemonmove_stddev_pop_order_by.serializer)
      ..add(Gpokemonmove_stddev_samp_order_by.serializer)
      ..add(Gpokemonmove_sum_order_by.serializer)
      ..add(Gpokemonmove_var_pop_order_by.serializer)
      ..add(Gpokemonmove_var_samp_order_by.serializer)
      ..add(Gpokemonmove_variance_order_by.serializer)
      ..add(Gpokemonshape_bool_exp.serializer)
      ..add(Gpokemonshape_order_by.serializer)
      ..add(Gpokemonshape_select_column.serializer)
      ..add(Gpokemonshapename_aggregate_bool_exp.serializer)
      ..add(Gpokemonshapename_aggregate_bool_exp_count.serializer)
      ..add(Gpokemonshapename_aggregate_order_by.serializer)
      ..add(Gpokemonshapename_avg_order_by.serializer)
      ..add(Gpokemonshapename_bool_exp.serializer)
      ..add(Gpokemonshapename_max_order_by.serializer)
      ..add(Gpokemonshapename_min_order_by.serializer)
      ..add(Gpokemonshapename_order_by.serializer)
      ..add(Gpokemonshapename_select_column.serializer)
      ..add(Gpokemonshapename_stddev_order_by.serializer)
      ..add(Gpokemonshapename_stddev_pop_order_by.serializer)
      ..add(Gpokemonshapename_stddev_samp_order_by.serializer)
      ..add(Gpokemonshapename_sum_order_by.serializer)
      ..add(Gpokemonshapename_var_pop_order_by.serializer)
      ..add(Gpokemonshapename_var_samp_order_by.serializer)
      ..add(Gpokemonshapename_variance_order_by.serializer)
      ..add(Gpokemonspecies_aggregate_bool_exp.serializer)
      ..add(Gpokemonspecies_aggregate_bool_exp_bool_and.serializer)
      ..add(Gpokemonspecies_aggregate_bool_exp_bool_or.serializer)
      ..add(Gpokemonspecies_aggregate_bool_exp_count.serializer)
      ..add(Gpokemonspecies_aggregate_order_by.serializer)
      ..add(Gpokemonspecies_avg_order_by.serializer)
      ..add(Gpokemonspecies_bool_exp.serializer)
      ..add(Gpokemonspecies_max_order_by.serializer)
      ..add(Gpokemonspecies_min_order_by.serializer)
      ..add(Gpokemonspecies_order_by.serializer)
      ..add(Gpokemonspecies_select_column.serializer)
      ..add(
          Gpokemonspecies_select_column_pokemonspecies_aggregate_bool_exp_bool_and_arguments_columns
              .serializer)
      ..add(
          Gpokemonspecies_select_column_pokemonspecies_aggregate_bool_exp_bool_or_arguments_columns
              .serializer)
      ..add(Gpokemonspecies_stddev_order_by.serializer)
      ..add(Gpokemonspecies_stddev_pop_order_by.serializer)
      ..add(Gpokemonspecies_stddev_samp_order_by.serializer)
      ..add(Gpokemonspecies_sum_order_by.serializer)
      ..add(Gpokemonspecies_var_pop_order_by.serializer)
      ..add(Gpokemonspecies_var_samp_order_by.serializer)
      ..add(Gpokemonspecies_variance_order_by.serializer)
      ..add(Gpokemonspeciesdescription_aggregate_bool_exp.serializer)
      ..add(Gpokemonspeciesdescription_aggregate_bool_exp_count.serializer)
      ..add(Gpokemonspeciesdescription_aggregate_order_by.serializer)
      ..add(Gpokemonspeciesdescription_avg_order_by.serializer)
      ..add(Gpokemonspeciesdescription_bool_exp.serializer)
      ..add(Gpokemonspeciesdescription_max_order_by.serializer)
      ..add(Gpokemonspeciesdescription_min_order_by.serializer)
      ..add(Gpokemonspeciesdescription_order_by.serializer)
      ..add(Gpokemonspeciesdescription_select_column.serializer)
      ..add(Gpokemonspeciesdescription_stddev_order_by.serializer)
      ..add(Gpokemonspeciesdescription_stddev_pop_order_by.serializer)
      ..add(Gpokemonspeciesdescription_stddev_samp_order_by.serializer)
      ..add(Gpokemonspeciesdescription_sum_order_by.serializer)
      ..add(Gpokemonspeciesdescription_var_pop_order_by.serializer)
      ..add(Gpokemonspeciesdescription_var_samp_order_by.serializer)
      ..add(Gpokemonspeciesdescription_variance_order_by.serializer)
      ..add(Gpokemonspeciesflavortext_aggregate_bool_exp.serializer)
      ..add(Gpokemonspeciesflavortext_aggregate_bool_exp_count.serializer)
      ..add(Gpokemonspeciesflavortext_aggregate_order_by.serializer)
      ..add(Gpokemonspeciesflavortext_avg_order_by.serializer)
      ..add(Gpokemonspeciesflavortext_bool_exp.serializer)
      ..add(Gpokemonspeciesflavortext_max_order_by.serializer)
      ..add(Gpokemonspeciesflavortext_min_order_by.serializer)
      ..add(Gpokemonspeciesflavortext_order_by.serializer)
      ..add(Gpokemonspeciesflavortext_select_column.serializer)
      ..add(Gpokemonspeciesflavortext_stddev_order_by.serializer)
      ..add(Gpokemonspeciesflavortext_stddev_pop_order_by.serializer)
      ..add(Gpokemonspeciesflavortext_stddev_samp_order_by.serializer)
      ..add(Gpokemonspeciesflavortext_sum_order_by.serializer)
      ..add(Gpokemonspeciesflavortext_var_pop_order_by.serializer)
      ..add(Gpokemonspeciesflavortext_var_samp_order_by.serializer)
      ..add(Gpokemonspeciesflavortext_variance_order_by.serializer)
      ..add(Gpokemonspeciesname_aggregate_bool_exp.serializer)
      ..add(Gpokemonspeciesname_aggregate_bool_exp_count.serializer)
      ..add(Gpokemonspeciesname_aggregate_order_by.serializer)
      ..add(Gpokemonspeciesname_avg_order_by.serializer)
      ..add(Gpokemonspeciesname_bool_exp.serializer)
      ..add(Gpokemonspeciesname_max_order_by.serializer)
      ..add(Gpokemonspeciesname_min_order_by.serializer)
      ..add(Gpokemonspeciesname_order_by.serializer)
      ..add(Gpokemonspeciesname_select_column.serializer)
      ..add(Gpokemonspeciesname_stddev_order_by.serializer)
      ..add(Gpokemonspeciesname_stddev_pop_order_by.serializer)
      ..add(Gpokemonspeciesname_stddev_samp_order_by.serializer)
      ..add(Gpokemonspeciesname_sum_order_by.serializer)
      ..add(Gpokemonspeciesname_var_pop_order_by.serializer)
      ..add(Gpokemonspeciesname_var_samp_order_by.serializer)
      ..add(Gpokemonspeciesname_variance_order_by.serializer)
      ..add(Gpokemonsprites_aggregate_bool_exp.serializer)
      ..add(Gpokemonsprites_aggregate_bool_exp_count.serializer)
      ..add(Gpokemonsprites_aggregate_order_by.serializer)
      ..add(Gpokemonsprites_avg_order_by.serializer)
      ..add(Gpokemonsprites_bool_exp.serializer)
      ..add(Gpokemonsprites_max_order_by.serializer)
      ..add(Gpokemonsprites_min_order_by.serializer)
      ..add(Gpokemonsprites_order_by.serializer)
      ..add(Gpokemonsprites_select_column.serializer)
      ..add(Gpokemonsprites_stddev_order_by.serializer)
      ..add(Gpokemonsprites_stddev_pop_order_by.serializer)
      ..add(Gpokemonsprites_stddev_samp_order_by.serializer)
      ..add(Gpokemonsprites_sum_order_by.serializer)
      ..add(Gpokemonsprites_var_pop_order_by.serializer)
      ..add(Gpokemonsprites_var_samp_order_by.serializer)
      ..add(Gpokemonsprites_variance_order_by.serializer)
      ..add(Gpokemonstat_aggregate_bool_exp.serializer)
      ..add(Gpokemonstat_aggregate_bool_exp_count.serializer)
      ..add(Gpokemonstat_aggregate_order_by.serializer)
      ..add(Gpokemonstat_avg_order_by.serializer)
      ..add(Gpokemonstat_bool_exp.serializer)
      ..add(Gpokemonstat_max_order_by.serializer)
      ..add(Gpokemonstat_min_order_by.serializer)
      ..add(Gpokemonstat_order_by.serializer)
      ..add(Gpokemonstat_select_column.serializer)
      ..add(Gpokemonstat_stddev_order_by.serializer)
      ..add(Gpokemonstat_stddev_pop_order_by.serializer)
      ..add(Gpokemonstat_stddev_samp_order_by.serializer)
      ..add(Gpokemonstat_sum_order_by.serializer)
      ..add(Gpokemonstat_var_pop_order_by.serializer)
      ..add(Gpokemonstat_var_samp_order_by.serializer)
      ..add(Gpokemonstat_variance_order_by.serializer)
      ..add(Gpokemonstatpast_aggregate_bool_exp.serializer)
      ..add(Gpokemonstatpast_aggregate_bool_exp_count.serializer)
      ..add(Gpokemonstatpast_aggregate_order_by.serializer)
      ..add(Gpokemonstatpast_avg_order_by.serializer)
      ..add(Gpokemonstatpast_bool_exp.serializer)
      ..add(Gpokemonstatpast_max_order_by.serializer)
      ..add(Gpokemonstatpast_min_order_by.serializer)
      ..add(Gpokemonstatpast_order_by.serializer)
      ..add(Gpokemonstatpast_select_column.serializer)
      ..add(Gpokemonstatpast_stddev_order_by.serializer)
      ..add(Gpokemonstatpast_stddev_pop_order_by.serializer)
      ..add(Gpokemonstatpast_stddev_samp_order_by.serializer)
      ..add(Gpokemonstatpast_sum_order_by.serializer)
      ..add(Gpokemonstatpast_var_pop_order_by.serializer)
      ..add(Gpokemonstatpast_var_samp_order_by.serializer)
      ..add(Gpokemonstatpast_variance_order_by.serializer)
      ..add(Gpokemontype_aggregate_bool_exp.serializer)
      ..add(Gpokemontype_aggregate_bool_exp_count.serializer)
      ..add(Gpokemontype_aggregate_order_by.serializer)
      ..add(Gpokemontype_avg_order_by.serializer)
      ..add(Gpokemontype_bool_exp.serializer)
      ..add(Gpokemontype_max_order_by.serializer)
      ..add(Gpokemontype_min_order_by.serializer)
      ..add(Gpokemontype_order_by.serializer)
      ..add(Gpokemontype_select_column.serializer)
      ..add(Gpokemontype_stddev_order_by.serializer)
      ..add(Gpokemontype_stddev_pop_order_by.serializer)
      ..add(Gpokemontype_stddev_samp_order_by.serializer)
      ..add(Gpokemontype_sum_order_by.serializer)
      ..add(Gpokemontype_var_pop_order_by.serializer)
      ..add(Gpokemontype_var_samp_order_by.serializer)
      ..add(Gpokemontype_variance_order_by.serializer)
      ..add(Gpokemontypepast_aggregate_bool_exp.serializer)
      ..add(Gpokemontypepast_aggregate_bool_exp_count.serializer)
      ..add(Gpokemontypepast_aggregate_order_by.serializer)
      ..add(Gpokemontypepast_avg_order_by.serializer)
      ..add(Gpokemontypepast_bool_exp.serializer)
      ..add(Gpokemontypepast_max_order_by.serializer)
      ..add(Gpokemontypepast_min_order_by.serializer)
      ..add(Gpokemontypepast_order_by.serializer)
      ..add(Gpokemontypepast_select_column.serializer)
      ..add(Gpokemontypepast_stddev_order_by.serializer)
      ..add(Gpokemontypepast_stddev_pop_order_by.serializer)
      ..add(Gpokemontypepast_stddev_samp_order_by.serializer)
      ..add(Gpokemontypepast_sum_order_by.serializer)
      ..add(Gpokemontypepast_var_pop_order_by.serializer)
      ..add(Gpokemontypepast_var_samp_order_by.serializer)
      ..add(Gpokemontypepast_variance_order_by.serializer)
      ..add(Gregion_bool_exp.serializer)
      ..add(Gregion_order_by.serializer)
      ..add(Gregion_select_column.serializer)
      ..add(Gregionname_aggregate_bool_exp.serializer)
      ..add(Gregionname_aggregate_bool_exp_count.serializer)
      ..add(Gregionname_aggregate_order_by.serializer)
      ..add(Gregionname_avg_order_by.serializer)
      ..add(Gregionname_bool_exp.serializer)
      ..add(Gregionname_max_order_by.serializer)
      ..add(Gregionname_min_order_by.serializer)
      ..add(Gregionname_order_by.serializer)
      ..add(Gregionname_select_column.serializer)
      ..add(Gregionname_stddev_order_by.serializer)
      ..add(Gregionname_stddev_pop_order_by.serializer)
      ..add(Gregionname_stddev_samp_order_by.serializer)
      ..add(Gregionname_sum_order_by.serializer)
      ..add(Gregionname_var_pop_order_by.serializer)
      ..add(Gregionname_var_samp_order_by.serializer)
      ..add(Gregionname_variance_order_by.serializer)
      ..add(Gstat_aggregate_bool_exp.serializer)
      ..add(Gstat_aggregate_bool_exp_bool_and.serializer)
      ..add(Gstat_aggregate_bool_exp_bool_or.serializer)
      ..add(Gstat_aggregate_bool_exp_count.serializer)
      ..add(Gstat_aggregate_order_by.serializer)
      ..add(Gstat_avg_order_by.serializer)
      ..add(Gstat_bool_exp.serializer)
      ..add(Gstat_max_order_by.serializer)
      ..add(Gstat_min_order_by.serializer)
      ..add(Gstat_order_by.serializer)
      ..add(Gstat_select_column.serializer)
      ..add(
          Gstat_select_column_stat_aggregate_bool_exp_bool_and_arguments_columns
              .serializer)
      ..add(
          Gstat_select_column_stat_aggregate_bool_exp_bool_or_arguments_columns
              .serializer)
      ..add(Gstat_stddev_order_by.serializer)
      ..add(Gstat_stddev_pop_order_by.serializer)
      ..add(Gstat_stddev_samp_order_by.serializer)
      ..add(Gstat_sum_order_by.serializer)
      ..add(Gstat_var_pop_order_by.serializer)
      ..add(Gstat_var_samp_order_by.serializer)
      ..add(Gstat_variance_order_by.serializer)
      ..add(Gstatname_aggregate_bool_exp.serializer)
      ..add(Gstatname_aggregate_bool_exp_count.serializer)
      ..add(Gstatname_aggregate_order_by.serializer)
      ..add(Gstatname_avg_order_by.serializer)
      ..add(Gstatname_bool_exp.serializer)
      ..add(Gstatname_max_order_by.serializer)
      ..add(Gstatname_min_order_by.serializer)
      ..add(Gstatname_order_by.serializer)
      ..add(Gstatname_select_column.serializer)
      ..add(Gstatname_stddev_order_by.serializer)
      ..add(Gstatname_stddev_pop_order_by.serializer)
      ..add(Gstatname_stddev_samp_order_by.serializer)
      ..add(Gstatname_sum_order_by.serializer)
      ..add(Gstatname_var_pop_order_by.serializer)
      ..add(Gstatname_var_samp_order_by.serializer)
      ..add(Gstatname_variance_order_by.serializer)
      ..add(Gsupercontestcombo_aggregate_bool_exp.serializer)
      ..add(Gsupercontestcombo_aggregate_bool_exp_count.serializer)
      ..add(Gsupercontestcombo_aggregate_order_by.serializer)
      ..add(Gsupercontestcombo_avg_order_by.serializer)
      ..add(Gsupercontestcombo_bool_exp.serializer)
      ..add(Gsupercontestcombo_max_order_by.serializer)
      ..add(Gsupercontestcombo_min_order_by.serializer)
      ..add(Gsupercontestcombo_order_by.serializer)
      ..add(Gsupercontestcombo_select_column.serializer)
      ..add(Gsupercontestcombo_stddev_order_by.serializer)
      ..add(Gsupercontestcombo_stddev_pop_order_by.serializer)
      ..add(Gsupercontestcombo_stddev_samp_order_by.serializer)
      ..add(Gsupercontestcombo_sum_order_by.serializer)
      ..add(Gsupercontestcombo_var_pop_order_by.serializer)
      ..add(Gsupercontestcombo_var_samp_order_by.serializer)
      ..add(Gsupercontestcombo_variance_order_by.serializer)
      ..add(Gsupercontesteffect_bool_exp.serializer)
      ..add(Gsupercontesteffect_order_by.serializer)
      ..add(Gsupercontesteffect_select_column.serializer)
      ..add(Gsupercontesteffectflavortext_aggregate_bool_exp.serializer)
      ..add(Gsupercontesteffectflavortext_aggregate_bool_exp_count.serializer)
      ..add(Gsupercontesteffectflavortext_aggregate_order_by.serializer)
      ..add(Gsupercontesteffectflavortext_avg_order_by.serializer)
      ..add(Gsupercontesteffectflavortext_bool_exp.serializer)
      ..add(Gsupercontesteffectflavortext_max_order_by.serializer)
      ..add(Gsupercontesteffectflavortext_min_order_by.serializer)
      ..add(Gsupercontesteffectflavortext_order_by.serializer)
      ..add(Gsupercontesteffectflavortext_select_column.serializer)
      ..add(Gsupercontesteffectflavortext_stddev_order_by.serializer)
      ..add(Gsupercontesteffectflavortext_stddev_pop_order_by.serializer)
      ..add(Gsupercontesteffectflavortext_stddev_samp_order_by.serializer)
      ..add(Gsupercontesteffectflavortext_sum_order_by.serializer)
      ..add(Gsupercontesteffectflavortext_var_pop_order_by.serializer)
      ..add(Gsupercontesteffectflavortext_var_samp_order_by.serializer)
      ..add(Gsupercontesteffectflavortext_variance_order_by.serializer)
      ..add(Gtype_aggregate_bool_exp.serializer)
      ..add(Gtype_aggregate_bool_exp_count.serializer)
      ..add(Gtype_aggregate_order_by.serializer)
      ..add(Gtype_avg_order_by.serializer)
      ..add(Gtype_bool_exp.serializer)
      ..add(Gtype_max_order_by.serializer)
      ..add(Gtype_min_order_by.serializer)
      ..add(Gtype_order_by.serializer)
      ..add(Gtype_select_column.serializer)
      ..add(Gtype_stddev_order_by.serializer)
      ..add(Gtype_stddev_pop_order_by.serializer)
      ..add(Gtype_stddev_samp_order_by.serializer)
      ..add(Gtype_sum_order_by.serializer)
      ..add(Gtype_var_pop_order_by.serializer)
      ..add(Gtype_var_samp_order_by.serializer)
      ..add(Gtype_variance_order_by.serializer)
      ..add(Gtypeefficacy_aggregate_bool_exp.serializer)
      ..add(Gtypeefficacy_aggregate_bool_exp_count.serializer)
      ..add(Gtypeefficacy_aggregate_order_by.serializer)
      ..add(Gtypeefficacy_avg_order_by.serializer)
      ..add(Gtypeefficacy_bool_exp.serializer)
      ..add(Gtypeefficacy_max_order_by.serializer)
      ..add(Gtypeefficacy_min_order_by.serializer)
      ..add(Gtypeefficacy_order_by.serializer)
      ..add(Gtypeefficacy_select_column.serializer)
      ..add(Gtypeefficacy_stddev_order_by.serializer)
      ..add(Gtypeefficacy_stddev_pop_order_by.serializer)
      ..add(Gtypeefficacy_stddev_samp_order_by.serializer)
      ..add(Gtypeefficacy_sum_order_by.serializer)
      ..add(Gtypeefficacy_var_pop_order_by.serializer)
      ..add(Gtypeefficacy_var_samp_order_by.serializer)
      ..add(Gtypeefficacy_variance_order_by.serializer)
      ..add(Gtypeefficacypast_aggregate_bool_exp.serializer)
      ..add(Gtypeefficacypast_aggregate_bool_exp_count.serializer)
      ..add(Gtypeefficacypast_aggregate_order_by.serializer)
      ..add(Gtypeefficacypast_avg_order_by.serializer)
      ..add(Gtypeefficacypast_bool_exp.serializer)
      ..add(Gtypeefficacypast_max_order_by.serializer)
      ..add(Gtypeefficacypast_min_order_by.serializer)
      ..add(Gtypeefficacypast_order_by.serializer)
      ..add(Gtypeefficacypast_select_column.serializer)
      ..add(Gtypeefficacypast_stddev_order_by.serializer)
      ..add(Gtypeefficacypast_stddev_pop_order_by.serializer)
      ..add(Gtypeefficacypast_stddev_samp_order_by.serializer)
      ..add(Gtypeefficacypast_sum_order_by.serializer)
      ..add(Gtypeefficacypast_var_pop_order_by.serializer)
      ..add(Gtypeefficacypast_var_samp_order_by.serializer)
      ..add(Gtypeefficacypast_variance_order_by.serializer)
      ..add(Gtypegameindex_aggregate_bool_exp.serializer)
      ..add(Gtypegameindex_aggregate_bool_exp_count.serializer)
      ..add(Gtypegameindex_aggregate_order_by.serializer)
      ..add(Gtypegameindex_avg_order_by.serializer)
      ..add(Gtypegameindex_bool_exp.serializer)
      ..add(Gtypegameindex_max_order_by.serializer)
      ..add(Gtypegameindex_min_order_by.serializer)
      ..add(Gtypegameindex_order_by.serializer)
      ..add(Gtypegameindex_select_column.serializer)
      ..add(Gtypegameindex_stddev_order_by.serializer)
      ..add(Gtypegameindex_stddev_pop_order_by.serializer)
      ..add(Gtypegameindex_stddev_samp_order_by.serializer)
      ..add(Gtypegameindex_sum_order_by.serializer)
      ..add(Gtypegameindex_var_pop_order_by.serializer)
      ..add(Gtypegameindex_var_samp_order_by.serializer)
      ..add(Gtypegameindex_variance_order_by.serializer)
      ..add(Gtypename_aggregate_bool_exp.serializer)
      ..add(Gtypename_aggregate_bool_exp_count.serializer)
      ..add(Gtypename_aggregate_order_by.serializer)
      ..add(Gtypename_avg_order_by.serializer)
      ..add(Gtypename_bool_exp.serializer)
      ..add(Gtypename_max_order_by.serializer)
      ..add(Gtypename_min_order_by.serializer)
      ..add(Gtypename_order_by.serializer)
      ..add(Gtypename_select_column.serializer)
      ..add(Gtypename_stddev_order_by.serializer)
      ..add(Gtypename_stddev_pop_order_by.serializer)
      ..add(Gtypename_stddev_samp_order_by.serializer)
      ..add(Gtypename_sum_order_by.serializer)
      ..add(Gtypename_var_pop_order_by.serializer)
      ..add(Gtypename_var_samp_order_by.serializer)
      ..add(Gtypename_variance_order_by.serializer)
      ..add(Gversion_aggregate_bool_exp.serializer)
      ..add(Gversion_aggregate_bool_exp_count.serializer)
      ..add(Gversion_aggregate_order_by.serializer)
      ..add(Gversion_avg_order_by.serializer)
      ..add(Gversion_bool_exp.serializer)
      ..add(Gversion_max_order_by.serializer)
      ..add(Gversion_min_order_by.serializer)
      ..add(Gversion_order_by.serializer)
      ..add(Gversion_select_column.serializer)
      ..add(Gversion_stddev_order_by.serializer)
      ..add(Gversion_stddev_pop_order_by.serializer)
      ..add(Gversion_stddev_samp_order_by.serializer)
      ..add(Gversion_sum_order_by.serializer)
      ..add(Gversion_var_pop_order_by.serializer)
      ..add(Gversion_var_samp_order_by.serializer)
      ..add(Gversion_variance_order_by.serializer)
      ..add(Gversiongroup_aggregate_bool_exp.serializer)
      ..add(Gversiongroup_aggregate_bool_exp_count.serializer)
      ..add(Gversiongroup_aggregate_order_by.serializer)
      ..add(Gversiongroup_avg_order_by.serializer)
      ..add(Gversiongroup_bool_exp.serializer)
      ..add(Gversiongroup_max_order_by.serializer)
      ..add(Gversiongroup_min_order_by.serializer)
      ..add(Gversiongroup_order_by.serializer)
      ..add(Gversiongroup_select_column.serializer)
      ..add(Gversiongroup_stddev_order_by.serializer)
      ..add(Gversiongroup_stddev_pop_order_by.serializer)
      ..add(Gversiongroup_stddev_samp_order_by.serializer)
      ..add(Gversiongroup_sum_order_by.serializer)
      ..add(Gversiongroup_var_pop_order_by.serializer)
      ..add(Gversiongroup_var_samp_order_by.serializer)
      ..add(Gversiongroup_variance_order_by.serializer)
      ..add(Gversiongroupmovelearnmethod_aggregate_bool_exp.serializer)
      ..add(Gversiongroupmovelearnmethod_aggregate_bool_exp_count.serializer)
      ..add(Gversiongroupmovelearnmethod_aggregate_order_by.serializer)
      ..add(Gversiongroupmovelearnmethod_avg_order_by.serializer)
      ..add(Gversiongroupmovelearnmethod_bool_exp.serializer)
      ..add(Gversiongroupmovelearnmethod_max_order_by.serializer)
      ..add(Gversiongroupmovelearnmethod_min_order_by.serializer)
      ..add(Gversiongroupmovelearnmethod_order_by.serializer)
      ..add(Gversiongroupmovelearnmethod_select_column.serializer)
      ..add(Gversiongroupmovelearnmethod_stddev_order_by.serializer)
      ..add(Gversiongroupmovelearnmethod_stddev_pop_order_by.serializer)
      ..add(Gversiongroupmovelearnmethod_stddev_samp_order_by.serializer)
      ..add(Gversiongroupmovelearnmethod_sum_order_by.serializer)
      ..add(Gversiongroupmovelearnmethod_var_pop_order_by.serializer)
      ..add(Gversiongroupmovelearnmethod_var_samp_order_by.serializer)
      ..add(Gversiongroupmovelearnmethod_variance_order_by.serializer)
      ..add(Gversiongroupregion_aggregate_bool_exp.serializer)
      ..add(Gversiongroupregion_aggregate_bool_exp_count.serializer)
      ..add(Gversiongroupregion_aggregate_order_by.serializer)
      ..add(Gversiongroupregion_avg_order_by.serializer)
      ..add(Gversiongroupregion_bool_exp.serializer)
      ..add(Gversiongroupregion_max_order_by.serializer)
      ..add(Gversiongroupregion_min_order_by.serializer)
      ..add(Gversiongroupregion_order_by.serializer)
      ..add(Gversiongroupregion_select_column.serializer)
      ..add(Gversiongroupregion_stddev_order_by.serializer)
      ..add(Gversiongroupregion_stddev_pop_order_by.serializer)
      ..add(Gversiongroupregion_stddev_samp_order_by.serializer)
      ..add(Gversiongroupregion_sum_order_by.serializer)
      ..add(Gversiongroupregion_var_pop_order_by.serializer)
      ..add(Gversiongroupregion_var_samp_order_by.serializer)
      ..add(Gversiongroupregion_variance_order_by.serializer)
      ..add(Gversionname_aggregate_bool_exp.serializer)
      ..add(Gversionname_aggregate_bool_exp_count.serializer)
      ..add(Gversionname_aggregate_order_by.serializer)
      ..add(Gversionname_avg_order_by.serializer)
      ..add(Gversionname_bool_exp.serializer)
      ..add(Gversionname_max_order_by.serializer)
      ..add(Gversionname_min_order_by.serializer)
      ..add(Gversionname_order_by.serializer)
      ..add(Gversionname_select_column.serializer)
      ..add(Gversionname_stddev_order_by.serializer)
      ..add(Gversionname_stddev_pop_order_by.serializer)
      ..add(Gversionname_stddev_samp_order_by.serializer)
      ..add(Gversionname_sum_order_by.serializer)
      ..add(Gversionname_var_pop_order_by.serializer)
      ..add(Gversionname_var_samp_order_by.serializer)
      ..add(Gversionname_variance_order_by.serializer)
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(GPokemonCatalogData_pokemon)]),
          () => ListBuilder<GPokemonCatalogData_pokemon>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(GPokemonCatalogData_pokemon_stats)]),
          () => ListBuilder<GPokemonCatalogData_pokemon_stats>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(GPokemonCatalogData_pokemon_pokemontypes)]),
          () => ListBuilder<GPokemonCatalogData_pokemon_pokemontypes>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(GPokemonCatalogData_pokemon_pokemonsprites)
          ]),
          () => ListBuilder<GPokemonCatalogData_pokemon_pokemonsprites>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(GPokemonDetailData_pokemon)]),
          () => ListBuilder<GPokemonDetailData_pokemon>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(GPokemonDetailData_typeEfficacies)]),
          () => ListBuilder<GPokemonDetailData_typeEfficacies>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(GPokemonDetailData_pokemon_abilities_ability_names)
          ]),
          () =>
              ListBuilder<GPokemonDetailData_pokemon_abilities_ability_names>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(
                GPokemonDetailData_pokemon_abilities_ability_flavorTexts)
          ]),
          () => ListBuilder<
              GPokemonDetailData_pokemon_abilities_ability_flavorTexts>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(GPokemonDetailData_pokemon_abilities_ability_effects)
          ]),
          () => ListBuilder<
              GPokemonDetailData_pokemon_abilities_ability_effects>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(GPokemonDetailData_pokemon_moves_move_names)
          ]),
          () => ListBuilder<GPokemonDetailData_pokemon_moves_move_names>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(
                GPokemonDetailData_pokemon_species_eggGroups_egggroup_names)
          ]),
          () => ListBuilder<
              GPokemonDetailData_pokemon_species_eggGroups_egggroup_names>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(
                GPokemonDetailData_pokemon_species_evolutionChain_species)
          ]),
          () => ListBuilder<
              GPokemonDetailData_pokemon_species_evolutionChain_species>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(
                GPokemonDetailData_pokemon_species_evolutionChain_species_names)
          ]),
          () => ListBuilder<
              GPokemonDetailData_pokemon_species_evolutionChain_species_names>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(
                GPokemonDetailData_pokemon_species_evolutionChain_species_evolutions)
          ]),
          () => ListBuilder<
              GPokemonDetailData_pokemon_species_evolutionChain_species_evolutions>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(GPokemonDetailData_pokemon_species_names)]),
          () => ListBuilder<GPokemonDetailData_pokemon_species_names>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(GPokemonDetailData_pokemon_species_eggGroups)
          ]),
          () => ListBuilder<GPokemonDetailData_pokemon_species_eggGroups>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(GPokemonDetailData_pokemon_species_variants)
          ]),
          () => ListBuilder<GPokemonDetailData_pokemon_species_variants>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(GPokemonDetailData_pokemon_types)]),
          () => ListBuilder<GPokemonDetailData_pokemon_types>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(GPokemonDetailData_pokemon_sprites)]),
          () => ListBuilder<GPokemonDetailData_pokemon_sprites>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(GPokemonDetailData_pokemon_stats)]),
          () => ListBuilder<GPokemonDetailData_pokemon_stats>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(GPokemonDetailData_pokemon_abilities)]),
          () => ListBuilder<GPokemonDetailData_pokemon_abilities>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(GPokemonDetailData_pokemon_moves)]),
          () => ListBuilder<GPokemonDetailData_pokemon_moves>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(GPokemonDetailData_pokemon_types_type_names)
          ]),
          () => ListBuilder<GPokemonDetailData_pokemon_types_type_names>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Gability_bool_exp)]),
          () => ListBuilder<Gability_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Gability_bool_exp)]),
          () => ListBuilder<Gability_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gability_select_column)]),
          () => ListBuilder<Gability_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gabilitychange_bool_exp)]),
          () => ListBuilder<Gabilitychange_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gabilitychange_bool_exp)]),
          () => ListBuilder<Gabilitychange_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gabilitychange_select_column)]),
          () => ListBuilder<Gabilitychange_select_column>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gabilitychangeeffecttext_bool_exp)]),
          () => ListBuilder<Gabilitychangeeffecttext_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gabilitychangeeffecttext_bool_exp)]),
          () => ListBuilder<Gabilitychangeeffecttext_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gabilitychangeeffecttext_select_column)]),
          () => ListBuilder<Gabilitychangeeffecttext_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gabilityeffecttext_bool_exp)]),
          () => ListBuilder<Gabilityeffecttext_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gabilityeffecttext_bool_exp)]),
          () => ListBuilder<Gabilityeffecttext_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gabilityeffecttext_select_column)]),
          () => ListBuilder<Gabilityeffecttext_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gabilityflavortext_bool_exp)]),
          () => ListBuilder<Gabilityflavortext_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gabilityflavortext_bool_exp)]),
          () => ListBuilder<Gabilityflavortext_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gabilityflavortext_select_column)]),
          () => ListBuilder<Gabilityflavortext_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gabilityname_bool_exp)]),
          () => ListBuilder<Gabilityname_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gabilityname_bool_exp)]),
          () => ListBuilder<Gabilityname_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gabilityname_select_column)]),
          () => ListBuilder<Gabilityname_select_column>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Gberry_bool_exp)]),
          () => ListBuilder<Gberry_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Gberry_bool_exp)]),
          () => ListBuilder<Gberry_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gberry_select_column)]),
          () => ListBuilder<Gberry_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gberryfirmness_bool_exp)]),
          () => ListBuilder<Gberryfirmness_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gberryfirmness_bool_exp)]),
          () => ListBuilder<Gberryfirmness_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gberryfirmnessname_bool_exp)]),
          () => ListBuilder<Gberryfirmnessname_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gberryfirmnessname_bool_exp)]),
          () => ListBuilder<Gberryfirmnessname_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gberryfirmnessname_select_column)]),
          () => ListBuilder<Gberryfirmnessname_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gberryflavor_bool_exp)]),
          () => ListBuilder<Gberryflavor_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gberryflavor_bool_exp)]),
          () => ListBuilder<Gberryflavor_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gberryflavor_select_column)]),
          () => ListBuilder<Gberryflavor_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gberryflavormap_bool_exp)]),
          () => ListBuilder<Gberryflavormap_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gberryflavormap_bool_exp)]),
          () => ListBuilder<Gberryflavormap_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gberryflavormap_select_column)]),
          () => ListBuilder<Gberryflavormap_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gberryflavorname_bool_exp)]),
          () => ListBuilder<Gberryflavorname_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gberryflavorname_bool_exp)]),
          () => ListBuilder<Gberryflavorname_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gberryflavorname_select_column)]),
          () => ListBuilder<Gberryflavorname_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gcharacteristic_bool_exp)]),
          () => ListBuilder<Gcharacteristic_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gcharacteristic_bool_exp)]),
          () => ListBuilder<Gcharacteristic_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gcharacteristic_select_column)]),
          () => ListBuilder<Gcharacteristic_select_column>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gcharacteristicdescription_bool_exp)]),
          () => ListBuilder<Gcharacteristicdescription_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gcharacteristicdescription_bool_exp)]),
          () => ListBuilder<Gcharacteristicdescription_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gcharacteristicdescription_select_column)]),
          () => ListBuilder<Gcharacteristicdescription_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gcontestcombo_bool_exp)]),
          () => ListBuilder<Gcontestcombo_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gcontestcombo_bool_exp)]),
          () => ListBuilder<Gcontestcombo_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gcontestcombo_select_column)]),
          () => ListBuilder<Gcontestcombo_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gcontesteffect_bool_exp)]),
          () => ListBuilder<Gcontesteffect_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gcontesteffect_bool_exp)]),
          () => ListBuilder<Gcontesteffect_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gcontesteffecteffecttext_bool_exp)]),
          () => ListBuilder<Gcontesteffecteffecttext_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gcontesteffecteffecttext_bool_exp)]),
          () => ListBuilder<Gcontesteffecteffecttext_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gcontesteffecteffecttext_select_column)]),
          () => ListBuilder<Gcontesteffecteffecttext_select_column>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gcontesteffectflavortext_bool_exp)]),
          () => ListBuilder<Gcontesteffectflavortext_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gcontesteffectflavortext_bool_exp)]),
          () => ListBuilder<Gcontesteffectflavortext_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gcontesteffectflavortext_select_column)]),
          () => ListBuilder<Gcontesteffectflavortext_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gcontesttype_bool_exp)]),
          () => ListBuilder<Gcontesttype_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gcontesttype_bool_exp)]),
          () => ListBuilder<Gcontesttype_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gcontesttypename_bool_exp)]),
          () => ListBuilder<Gcontesttypename_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gcontesttypename_bool_exp)]),
          () => ListBuilder<Gcontesttypename_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gcontesttypename_select_column)]),
          () => ListBuilder<Gcontesttypename_select_column>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Gcurrency_bool_exp)]),
          () => ListBuilder<Gcurrency_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Gcurrency_bool_exp)]),
          () => ListBuilder<Gcurrency_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gcurrencyname_bool_exp)]),
          () => ListBuilder<Gcurrencyname_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gcurrencyname_bool_exp)]),
          () => ListBuilder<Gcurrencyname_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gcurrencyname_select_column)]),
          () => ListBuilder<Gcurrencyname_select_column>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Gegggroup_bool_exp)]),
          () => ListBuilder<Gegggroup_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Gegggroup_bool_exp)]),
          () => ListBuilder<Gegggroup_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gegggroupname_bool_exp)]),
          () => ListBuilder<Gegggroupname_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gegggroupname_bool_exp)]),
          () => ListBuilder<Gegggroupname_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gegggroupname_select_column)]),
          () => ListBuilder<Gegggroupname_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gencounter_bool_exp)]),
          () => ListBuilder<Gencounter_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gencounter_bool_exp)]),
          () => ListBuilder<Gencounter_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gencounter_select_column)]),
          () => ListBuilder<Gencounter_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gencountercondition_bool_exp)]),
          () => ListBuilder<Gencountercondition_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gencountercondition_bool_exp)]),
          () => ListBuilder<Gencountercondition_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gencounterconditionname_bool_exp)]),
          () => ListBuilder<Gencounterconditionname_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gencounterconditionname_bool_exp)]),
          () => ListBuilder<Gencounterconditionname_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gencounterconditionname_select_column)]),
          () => ListBuilder<Gencounterconditionname_select_column>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gencounterconditionvalue_bool_exp)]),
          () => ListBuilder<Gencounterconditionvalue_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gencounterconditionvalue_bool_exp)]),
          () => ListBuilder<Gencounterconditionvalue_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gencounterconditionvalue_select_column)]),
          () => ListBuilder<Gencounterconditionvalue_select_column>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gencounterconditionvaluemap_bool_exp)]),
          () => ListBuilder<Gencounterconditionvaluemap_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gencounterconditionvaluemap_bool_exp)]),
          () => ListBuilder<Gencounterconditionvaluemap_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(Gencounterconditionvaluemap_select_column)
          ]),
          () => ListBuilder<Gencounterconditionvaluemap_select_column>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gencounterconditionvaluename_bool_exp)]),
          () => ListBuilder<Gencounterconditionvaluename_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gencounterconditionvaluename_bool_exp)]),
          () => ListBuilder<Gencounterconditionvaluename_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(Gencounterconditionvaluename_select_column)
          ]),
          () => ListBuilder<Gencounterconditionvaluename_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gencountermethod_bool_exp)]),
          () => ListBuilder<Gencountermethod_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gencountermethod_bool_exp)]),
          () => ListBuilder<Gencountermethod_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gencountermethodname_bool_exp)]),
          () => ListBuilder<Gencountermethodname_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gencountermethodname_bool_exp)]),
          () => ListBuilder<Gencountermethodname_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gencountermethodname_select_column)]),
          () => ListBuilder<Gencountermethodname_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gencounterslot_bool_exp)]),
          () => ListBuilder<Gencounterslot_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gencounterslot_bool_exp)]),
          () => ListBuilder<Gencounterslot_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gencounterslot_select_column)]),
          () => ListBuilder<Gencounterslot_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gevolutionchain_bool_exp)]),
          () => ListBuilder<Gevolutionchain_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gevolutionchain_bool_exp)]),
          () => ListBuilder<Gevolutionchain_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gevolutionchain_select_column)]),
          () => ListBuilder<Gevolutionchain_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gevolutiontrigger_bool_exp)]),
          () => ListBuilder<Gevolutiontrigger_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gevolutiontrigger_bool_exp)]),
          () => ListBuilder<Gevolutiontrigger_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gevolutiontriggername_bool_exp)]),
          () => ListBuilder<Gevolutiontriggername_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gevolutiontriggername_bool_exp)]),
          () => ListBuilder<Gevolutiontriggername_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gevolutiontriggername_select_column)]),
          () => ListBuilder<Gevolutiontriggername_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gevolutionvariable_bool_exp)]),
          () => ListBuilder<Gevolutionvariable_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gevolutionvariable_bool_exp)]),
          () => ListBuilder<Gevolutionvariable_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gevolutionvariable_select_column)]),
          () => ListBuilder<Gevolutionvariable_select_column>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gevolutionvariabledescription_bool_exp)]),
          () => ListBuilder<Gevolutionvariabledescription_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gevolutionvariabledescription_bool_exp)]),
          () => ListBuilder<Gevolutionvariabledescription_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(Gevolutionvariabledescription_select_column)
          ]),
          () => ListBuilder<Gevolutionvariabledescription_select_column>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gevolutionvariablename_bool_exp)]),
          () => ListBuilder<Gevolutionvariablename_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gevolutionvariablename_bool_exp)]),
          () => ListBuilder<Gevolutionvariablename_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gevolutionvariablename_select_column)]),
          () => ListBuilder<Gevolutionvariablename_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gexperience_bool_exp)]),
          () => ListBuilder<Gexperience_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gexperience_bool_exp)]),
          () => ListBuilder<Gexperience_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gexperience_select_column)]),
          () => ListBuilder<Gexperience_select_column>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Gfloat8)]),
          () => ListBuilder<Gfloat8>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Gfloat8)]),
          () => ListBuilder<Gfloat8>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Ggender_bool_exp)]),
          () => ListBuilder<Ggender_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Ggender_bool_exp)]),
          () => ListBuilder<Ggender_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Ggeneration_bool_exp)]),
          () => ListBuilder<Ggeneration_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Ggeneration_bool_exp)]),
          () => ListBuilder<Ggeneration_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Ggeneration_select_column)]),
          () => ListBuilder<Ggeneration_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Ggenerationname_bool_exp)]),
          () => ListBuilder<Ggenerationname_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Ggenerationname_bool_exp)]),
          () => ListBuilder<Ggenerationname_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Ggenerationname_select_column)]),
          () => ListBuilder<Ggenerationname_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Ggrowthrate_bool_exp)]),
          () => ListBuilder<Ggrowthrate_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Ggrowthrate_bool_exp)]),
          () => ListBuilder<Ggrowthrate_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Ggrowthratedescription_bool_exp)]),
          () => ListBuilder<Ggrowthratedescription_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Ggrowthratedescription_bool_exp)]),
          () => ListBuilder<Ggrowthratedescription_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Ggrowthratedescription_select_column)]),
          () => ListBuilder<Ggrowthratedescription_select_column>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Gitem_bool_exp)]),
          () => ListBuilder<Gitem_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Gitem_bool_exp)]),
          () => ListBuilder<Gitem_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gitem_select_column)]),
          () => ListBuilder<Gitem_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gitemattribute_bool_exp)]),
          () => ListBuilder<Gitemattribute_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gitemattribute_bool_exp)]),
          () => ListBuilder<Gitemattribute_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gitemattributedescription_bool_exp)]),
          () => ListBuilder<Gitemattributedescription_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gitemattributedescription_bool_exp)]),
          () => ListBuilder<Gitemattributedescription_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gitemattributedescription_select_column)]),
          () => ListBuilder<Gitemattributedescription_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gitemattributemap_bool_exp)]),
          () => ListBuilder<Gitemattributemap_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gitemattributemap_bool_exp)]),
          () => ListBuilder<Gitemattributemap_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gitemattributemap_select_column)]),
          () => ListBuilder<Gitemattributemap_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gitemattributename_bool_exp)]),
          () => ListBuilder<Gitemattributename_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gitemattributename_bool_exp)]),
          () => ListBuilder<Gitemattributename_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gitemattributename_select_column)]),
          () => ListBuilder<Gitemattributename_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gitemcategory_bool_exp)]),
          () => ListBuilder<Gitemcategory_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gitemcategory_bool_exp)]),
          () => ListBuilder<Gitemcategory_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gitemcategory_select_column)]),
          () => ListBuilder<Gitemcategory_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gitemcategoryname_bool_exp)]),
          () => ListBuilder<Gitemcategoryname_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gitemcategoryname_bool_exp)]),
          () => ListBuilder<Gitemcategoryname_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gitemcategoryname_select_column)]),
          () => ListBuilder<Gitemcategoryname_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gitemeffecttext_bool_exp)]),
          () => ListBuilder<Gitemeffecttext_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gitemeffecttext_bool_exp)]),
          () => ListBuilder<Gitemeffecttext_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gitemeffecttext_select_column)]),
          () => ListBuilder<Gitemeffecttext_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gitemflavortext_bool_exp)]),
          () => ListBuilder<Gitemflavortext_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gitemflavortext_bool_exp)]),
          () => ListBuilder<Gitemflavortext_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gitemflavortext_select_column)]),
          () => ListBuilder<Gitemflavortext_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gitemflingeffect_bool_exp)]),
          () => ListBuilder<Gitemflingeffect_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gitemflingeffect_bool_exp)]),
          () => ListBuilder<Gitemflingeffect_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gitemflingeffecteffecttext_bool_exp)]),
          () => ListBuilder<Gitemflingeffecteffecttext_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gitemflingeffecteffecttext_bool_exp)]),
          () => ListBuilder<Gitemflingeffecteffecttext_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gitemflingeffecteffecttext_select_column)]),
          () => ListBuilder<Gitemflingeffecteffecttext_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gitemgameindex_bool_exp)]),
          () => ListBuilder<Gitemgameindex_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gitemgameindex_bool_exp)]),
          () => ListBuilder<Gitemgameindex_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gitemgameindex_select_column)]),
          () => ListBuilder<Gitemgameindex_select_column>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Gitemname_bool_exp)]),
          () => ListBuilder<Gitemname_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Gitemname_bool_exp)]),
          () => ListBuilder<Gitemname_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gitemname_select_column)]),
          () => ListBuilder<Gitemname_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gitempocket_bool_exp)]),
          () => ListBuilder<Gitempocket_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gitempocket_bool_exp)]),
          () => ListBuilder<Gitempocket_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gitempocketname_bool_exp)]),
          () => ListBuilder<Gitempocketname_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gitempocketname_bool_exp)]),
          () => ListBuilder<Gitempocketname_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gitempocketname_select_column)]),
          () => ListBuilder<Gitempocketname_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gitemprice_bool_exp)]),
          () => ListBuilder<Gitemprice_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gitemprice_bool_exp)]),
          () => ListBuilder<Gitemprice_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gitemprice_select_column)]),
          () => ListBuilder<Gitemprice_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gitemsprites_bool_exp)]),
          () => ListBuilder<Gitemsprites_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gitemsprites_bool_exp)]),
          () => ListBuilder<Gitemsprites_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gitemsprites_select_column)]),
          () => ListBuilder<Gitemsprites_select_column>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Glanguage_bool_exp)]),
          () => ListBuilder<Glanguage_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Glanguage_bool_exp)]),
          () => ListBuilder<Glanguage_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Glanguagename_bool_exp)]),
          () => ListBuilder<Glanguagename_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Glanguagename_bool_exp)]),
          () => ListBuilder<Glanguagename_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Glanguagename_select_column)]),
          () => ListBuilder<Glanguagename_select_column>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Glocation_bool_exp)]),
          () => ListBuilder<Glocation_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Glocation_bool_exp)]),
          () => ListBuilder<Glocation_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Glocation_select_column)]),
          () => ListBuilder<Glocation_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Glocationarea_bool_exp)]),
          () => ListBuilder<Glocationarea_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Glocationarea_bool_exp)]),
          () => ListBuilder<Glocationarea_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Glocationarea_select_column)]),
          () => ListBuilder<Glocationarea_select_column>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Glocationareaencounterrate_bool_exp)]),
          () => ListBuilder<Glocationareaencounterrate_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Glocationareaencounterrate_bool_exp)]),
          () => ListBuilder<Glocationareaencounterrate_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Glocationareaencounterrate_select_column)]),
          () => ListBuilder<Glocationareaencounterrate_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Glocationareaname_bool_exp)]),
          () => ListBuilder<Glocationareaname_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Glocationareaname_bool_exp)]),
          () => ListBuilder<Glocationareaname_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Glocationareaname_select_column)]),
          () => ListBuilder<Glocationareaname_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Glocationgameindex_bool_exp)]),
          () => ListBuilder<Glocationgameindex_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Glocationgameindex_bool_exp)]),
          () => ListBuilder<Glocationgameindex_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Glocationgameindex_select_column)]),
          () => ListBuilder<Glocationgameindex_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Glocationname_bool_exp)]),
          () => ListBuilder<Glocationname_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Glocationname_bool_exp)]),
          () => ListBuilder<Glocationname_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Glocationname_select_column)]),
          () => ListBuilder<Glocationname_select_column>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Gmachine_bool_exp)]),
          () => ListBuilder<Gmachine_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Gmachine_bool_exp)]),
          () => ListBuilder<Gmachine_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gmachine_select_column)]),
          () => ListBuilder<Gmachine_select_column>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Gmove_bool_exp)]),
          () => ListBuilder<Gmove_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Gmove_bool_exp)]),
          () => ListBuilder<Gmove_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gmove_select_column)]),
          () => ListBuilder<Gmove_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gmoveattribute_bool_exp)]),
          () => ListBuilder<Gmoveattribute_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gmoveattribute_bool_exp)]),
          () => ListBuilder<Gmoveattribute_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gmoveattributedescription_bool_exp)]),
          () => ListBuilder<Gmoveattributedescription_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gmoveattributedescription_bool_exp)]),
          () => ListBuilder<Gmoveattributedescription_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gmoveattributedescription_select_column)]),
          () => ListBuilder<Gmoveattributedescription_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gmoveattributemap_bool_exp)]),
          () => ListBuilder<Gmoveattributemap_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gmoveattributemap_bool_exp)]),
          () => ListBuilder<Gmoveattributemap_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gmoveattributemap_select_column)]),
          () => ListBuilder<Gmoveattributemap_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gmoveattributename_bool_exp)]),
          () => ListBuilder<Gmoveattributename_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gmoveattributename_bool_exp)]),
          () => ListBuilder<Gmoveattributename_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gmoveattributename_select_column)]),
          () => ListBuilder<Gmoveattributename_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gmovebattlestyle_bool_exp)]),
          () => ListBuilder<Gmovebattlestyle_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gmovebattlestyle_bool_exp)]),
          () => ListBuilder<Gmovebattlestyle_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gmovebattlestylename_bool_exp)]),
          () => ListBuilder<Gmovebattlestylename_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gmovebattlestylename_bool_exp)]),
          () => ListBuilder<Gmovebattlestylename_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gmovebattlestylename_select_column)]),
          () => ListBuilder<Gmovebattlestylename_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gmovechange_bool_exp)]),
          () => ListBuilder<Gmovechange_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gmovechange_bool_exp)]),
          () => ListBuilder<Gmovechange_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gmovechange_select_column)]),
          () => ListBuilder<Gmovechange_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gmovedamageclass_bool_exp)]),
          () => ListBuilder<Gmovedamageclass_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gmovedamageclass_bool_exp)]),
          () => ListBuilder<Gmovedamageclass_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gmovedamageclassdescription_bool_exp)]),
          () => ListBuilder<Gmovedamageclassdescription_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gmovedamageclassdescription_bool_exp)]),
          () => ListBuilder<Gmovedamageclassdescription_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(Gmovedamageclassdescription_select_column)
          ]),
          () => ListBuilder<Gmovedamageclassdescription_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gmovedamageclassname_bool_exp)]),
          () => ListBuilder<Gmovedamageclassname_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gmovedamageclassname_bool_exp)]),
          () => ListBuilder<Gmovedamageclassname_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gmovedamageclassname_select_column)]),
          () => ListBuilder<Gmovedamageclassname_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gmoveeffect_bool_exp)]),
          () => ListBuilder<Gmoveeffect_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gmoveeffect_bool_exp)]),
          () => ListBuilder<Gmoveeffect_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gmoveeffectchange_bool_exp)]),
          () => ListBuilder<Gmoveeffectchange_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gmoveeffectchange_bool_exp)]),
          () => ListBuilder<Gmoveeffectchange_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gmoveeffectchange_select_column)]),
          () => ListBuilder<Gmoveeffectchange_select_column>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gmoveeffectchangeeffecttext_bool_exp)]),
          () => ListBuilder<Gmoveeffectchangeeffecttext_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gmoveeffectchangeeffecttext_bool_exp)]),
          () => ListBuilder<Gmoveeffectchangeeffecttext_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(Gmoveeffectchangeeffecttext_select_column)
          ]),
          () => ListBuilder<Gmoveeffectchangeeffecttext_select_column>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gmoveeffecteffecttext_bool_exp)]),
          () => ListBuilder<Gmoveeffecteffecttext_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gmoveeffecteffecttext_bool_exp)]),
          () => ListBuilder<Gmoveeffecteffecttext_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gmoveeffecteffecttext_select_column)]),
          () => ListBuilder<Gmoveeffecteffecttext_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gmoveflavortext_bool_exp)]),
          () => ListBuilder<Gmoveflavortext_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gmoveflavortext_bool_exp)]),
          () => ListBuilder<Gmoveflavortext_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gmoveflavortext_select_column)]),
          () => ListBuilder<Gmoveflavortext_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gmovelearnmethod_bool_exp)]),
          () => ListBuilder<Gmovelearnmethod_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gmovelearnmethod_bool_exp)]),
          () => ListBuilder<Gmovelearnmethod_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gmovelearnmethoddescription_bool_exp)]),
          () => ListBuilder<Gmovelearnmethoddescription_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gmovelearnmethoddescription_bool_exp)]),
          () => ListBuilder<Gmovelearnmethoddescription_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(Gmovelearnmethoddescription_select_column)
          ]),
          () => ListBuilder<Gmovelearnmethoddescription_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gmovelearnmethodname_bool_exp)]),
          () => ListBuilder<Gmovelearnmethodname_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gmovelearnmethodname_bool_exp)]),
          () => ListBuilder<Gmovelearnmethodname_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gmovelearnmethodname_select_column)]),
          () => ListBuilder<Gmovelearnmethodname_select_column>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Gmovemeta_bool_exp)]),
          () => ListBuilder<Gmovemeta_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Gmovemeta_bool_exp)]),
          () => ListBuilder<Gmovemeta_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gmovemeta_select_column)]),
          () => ListBuilder<Gmovemeta_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gmovemetaailment_bool_exp)]),
          () => ListBuilder<Gmovemetaailment_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gmovemetaailment_bool_exp)]),
          () => ListBuilder<Gmovemetaailment_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gmovemetaailmentname_bool_exp)]),
          () => ListBuilder<Gmovemetaailmentname_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gmovemetaailmentname_bool_exp)]),
          () => ListBuilder<Gmovemetaailmentname_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gmovemetaailmentname_select_column)]),
          () => ListBuilder<Gmovemetaailmentname_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gmovemetacategory_bool_exp)]),
          () => ListBuilder<Gmovemetacategory_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gmovemetacategory_bool_exp)]),
          () => ListBuilder<Gmovemetacategory_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gmovemetacategorydescription_bool_exp)]),
          () => ListBuilder<Gmovemetacategorydescription_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gmovemetacategorydescription_bool_exp)]),
          () => ListBuilder<Gmovemetacategorydescription_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(Gmovemetacategorydescription_select_column)
          ]),
          () => ListBuilder<Gmovemetacategorydescription_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gmovemetastatchange_bool_exp)]),
          () => ListBuilder<Gmovemetastatchange_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gmovemetastatchange_bool_exp)]),
          () => ListBuilder<Gmovemetastatchange_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gmovemetastatchange_select_column)]),
          () => ListBuilder<Gmovemetastatchange_select_column>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Gmovename_bool_exp)]),
          () => ListBuilder<Gmovename_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Gmovename_bool_exp)]),
          () => ListBuilder<Gmovename_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gmovename_select_column)]),
          () => ListBuilder<Gmovename_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gmovetarget_bool_exp)]),
          () => ListBuilder<Gmovetarget_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gmovetarget_bool_exp)]),
          () => ListBuilder<Gmovetarget_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gmovetargetdescription_bool_exp)]),
          () => ListBuilder<Gmovetargetdescription_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gmovetargetdescription_bool_exp)]),
          () => ListBuilder<Gmovetargetdescription_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gmovetargetdescription_select_column)]),
          () => ListBuilder<Gmovetargetdescription_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gmovetargetname_bool_exp)]),
          () => ListBuilder<Gmovetargetname_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gmovetargetname_bool_exp)]),
          () => ListBuilder<Gmovetargetname_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gmovetargetname_select_column)]),
          () => ListBuilder<Gmovetargetname_select_column>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Gnature_bool_exp)]),
          () => ListBuilder<Gnature_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Gnature_bool_exp)]),
          () => ListBuilder<Gnature_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gnature_select_column)]),
          () => ListBuilder<Gnature_select_column>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gnaturebattlestylepreference_bool_exp)]),
          () => ListBuilder<Gnaturebattlestylepreference_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gnaturebattlestylepreference_bool_exp)]),
          () => ListBuilder<Gnaturebattlestylepreference_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(Gnaturebattlestylepreference_select_column)
          ]),
          () => ListBuilder<Gnaturebattlestylepreference_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gnaturename_bool_exp)]),
          () => ListBuilder<Gnaturename_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gnaturename_bool_exp)]),
          () => ListBuilder<Gnaturename_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gnaturename_select_column)]),
          () => ListBuilder<Gnaturename_select_column>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gnaturepokeathlonstat_bool_exp)]),
          () => ListBuilder<Gnaturepokeathlonstat_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gnaturepokeathlonstat_bool_exp)]),
          () => ListBuilder<Gnaturepokeathlonstat_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gnaturepokeathlonstat_select_column)]),
          () => ListBuilder<Gnaturepokeathlonstat_select_column>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Gpalpark_bool_exp)]),
          () => ListBuilder<Gpalpark_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Gpalpark_bool_exp)]),
          () => ListBuilder<Gpalpark_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpalpark_select_column)]),
          () => ListBuilder<Gpalpark_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpalparkarea_bool_exp)]),
          () => ListBuilder<Gpalparkarea_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpalparkarea_bool_exp)]),
          () => ListBuilder<Gpalparkarea_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpalparkareaname_bool_exp)]),
          () => ListBuilder<Gpalparkareaname_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpalparkareaname_bool_exp)]),
          () => ListBuilder<Gpalparkareaname_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gpalparkareaname_select_column)]),
          () => ListBuilder<Gpalparkareaname_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokeathlonstat_bool_exp)]),
          () => ListBuilder<Gpokeathlonstat_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokeathlonstat_bool_exp)]),
          () => ListBuilder<Gpokeathlonstat_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokeathlonstatname_bool_exp)]),
          () => ListBuilder<Gpokeathlonstatname_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokeathlonstatname_bool_exp)]),
          () => ListBuilder<Gpokeathlonstatname_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gpokeathlonstatname_select_column)]),
          () => ListBuilder<Gpokeathlonstatname_select_column>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Gpokedex_bool_exp)]),
          () => ListBuilder<Gpokedex_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Gpokedex_bool_exp)]),
          () => ListBuilder<Gpokedex_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokedex_select_column)]),
          () => ListBuilder<Gpokedex_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokedexdescription_bool_exp)]),
          () => ListBuilder<Gpokedexdescription_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokedexdescription_bool_exp)]),
          () => ListBuilder<Gpokedexdescription_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gpokedexdescription_select_column)]),
          () => ListBuilder<Gpokedexdescription_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokedexname_bool_exp)]),
          () => ListBuilder<Gpokedexname_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokedexname_bool_exp)]),
          () => ListBuilder<Gpokedexname_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokedexname_select_column)]),
          () => ListBuilder<Gpokedexname_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokedexversiongroup_bool_exp)]),
          () => ListBuilder<Gpokedexversiongroup_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokedexversiongroup_bool_exp)]),
          () => ListBuilder<Gpokedexversiongroup_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gpokedexversiongroup_select_column)]),
          () => ListBuilder<Gpokedexversiongroup_select_column>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Gpokemon_bool_exp)]),
          () => ListBuilder<Gpokemon_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Gpokemon_bool_exp)]),
          () => ListBuilder<Gpokemon_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemon_select_column)]),
          () => ListBuilder<Gpokemon_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemonability_bool_exp)]),
          () => ListBuilder<Gpokemonability_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemonability_bool_exp)]),
          () => ListBuilder<Gpokemonability_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemonability_select_column)]),
          () => ListBuilder<Gpokemonability_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemonabilitypast_bool_exp)]),
          () => ListBuilder<Gpokemonabilitypast_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemonabilitypast_bool_exp)]),
          () => ListBuilder<Gpokemonabilitypast_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gpokemonabilitypast_select_column)]),
          () => ListBuilder<Gpokemonabilitypast_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemoncolor_bool_exp)]),
          () => ListBuilder<Gpokemoncolor_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemoncolor_bool_exp)]),
          () => ListBuilder<Gpokemoncolor_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemoncolorname_bool_exp)]),
          () => ListBuilder<Gpokemoncolorname_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemoncolorname_bool_exp)]),
          () => ListBuilder<Gpokemoncolorname_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gpokemoncolorname_select_column)]),
          () => ListBuilder<Gpokemoncolorname_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemoncries_bool_exp)]),
          () => ListBuilder<Gpokemoncries_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemoncries_bool_exp)]),
          () => ListBuilder<Gpokemoncries_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemoncries_select_column)]),
          () => ListBuilder<Gpokemoncries_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemondexnumber_bool_exp)]),
          () => ListBuilder<Gpokemondexnumber_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemondexnumber_bool_exp)]),
          () => ListBuilder<Gpokemondexnumber_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gpokemondexnumber_select_column)]),
          () => ListBuilder<Gpokemondexnumber_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemonegggroup_bool_exp)]),
          () => ListBuilder<Gpokemonegggroup_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemonegggroup_bool_exp)]),
          () => ListBuilder<Gpokemonegggroup_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gpokemonegggroup_select_column)]),
          () => ListBuilder<Gpokemonegggroup_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemonevolution_bool_exp)]),
          () => ListBuilder<Gpokemonevolution_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemonevolution_bool_exp)]),
          () => ListBuilder<Gpokemonevolution_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gpokemonevolution_select_column)]),
          () => ListBuilder<Gpokemonevolution_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemonform_bool_exp)]),
          () => ListBuilder<Gpokemonform_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemonform_bool_exp)]),
          () => ListBuilder<Gpokemonform_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemonform_select_column)]),
          () => ListBuilder<Gpokemonform_select_column>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gpokemonformcondition_bool_exp)]),
          () => ListBuilder<Gpokemonformcondition_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gpokemonformcondition_bool_exp)]),
          () => ListBuilder<Gpokemonformcondition_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gpokemonformcondition_select_column)]),
          () => ListBuilder<Gpokemonformcondition_select_column>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gpokemonformflavortext_bool_exp)]),
          () => ListBuilder<Gpokemonformflavortext_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gpokemonformflavortext_bool_exp)]),
          () => ListBuilder<Gpokemonformflavortext_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gpokemonformflavortext_select_column)]),
          () => ListBuilder<Gpokemonformflavortext_select_column>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gpokemonformgeneration_bool_exp)]),
          () => ListBuilder<Gpokemonformgeneration_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gpokemonformgeneration_bool_exp)]),
          () => ListBuilder<Gpokemonformgeneration_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gpokemonformgeneration_select_column)]),
          () => ListBuilder<Gpokemonformgeneration_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemonformname_bool_exp)]),
          () => ListBuilder<Gpokemonformname_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemonformname_bool_exp)]),
          () => ListBuilder<Gpokemonformname_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gpokemonformname_select_column)]),
          () => ListBuilder<Gpokemonformname_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemonformsprites_bool_exp)]),
          () => ListBuilder<Gpokemonformsprites_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemonformsprites_bool_exp)]),
          () => ListBuilder<Gpokemonformsprites_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gpokemonformsprites_select_column)]),
          () => ListBuilder<Gpokemonformsprites_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemonformtrigger_bool_exp)]),
          () => ListBuilder<Gpokemonformtrigger_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemonformtrigger_bool_exp)]),
          () => ListBuilder<Gpokemonformtrigger_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemonformtype_bool_exp)]),
          () => ListBuilder<Gpokemonformtype_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemonformtype_bool_exp)]),
          () => ListBuilder<Gpokemonformtype_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gpokemonformtype_select_column)]),
          () => ListBuilder<Gpokemonformtype_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemongameindex_bool_exp)]),
          () => ListBuilder<Gpokemongameindex_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemongameindex_bool_exp)]),
          () => ListBuilder<Gpokemongameindex_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gpokemongameindex_select_column)]),
          () => ListBuilder<Gpokemongameindex_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemonhabitat_bool_exp)]),
          () => ListBuilder<Gpokemonhabitat_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemonhabitat_bool_exp)]),
          () => ListBuilder<Gpokemonhabitat_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemonhabitatname_bool_exp)]),
          () => ListBuilder<Gpokemonhabitatname_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemonhabitatname_bool_exp)]),
          () => ListBuilder<Gpokemonhabitatname_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gpokemonhabitatname_select_column)]),
          () => ListBuilder<Gpokemonhabitatname_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemonitem_bool_exp)]),
          () => ListBuilder<Gpokemonitem_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemonitem_bool_exp)]),
          () => ListBuilder<Gpokemonitem_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemonitem_select_column)]),
          () => ListBuilder<Gpokemonitem_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemonmove_bool_exp)]),
          () => ListBuilder<Gpokemonmove_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemonmove_bool_exp)]),
          () => ListBuilder<Gpokemonmove_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemonmove_select_column)]),
          () => ListBuilder<Gpokemonmove_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemonshape_bool_exp)]),
          () => ListBuilder<Gpokemonshape_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemonshape_bool_exp)]),
          () => ListBuilder<Gpokemonshape_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemonshapename_bool_exp)]),
          () => ListBuilder<Gpokemonshapename_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemonshapename_bool_exp)]),
          () => ListBuilder<Gpokemonshapename_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gpokemonshapename_select_column)]),
          () => ListBuilder<Gpokemonshapename_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemonspecies_bool_exp)]),
          () => ListBuilder<Gpokemonspecies_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemonspecies_bool_exp)]),
          () => ListBuilder<Gpokemonspecies_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemonspecies_select_column)]),
          () => ListBuilder<Gpokemonspecies_select_column>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gpokemonspeciesdescription_bool_exp)]),
          () => ListBuilder<Gpokemonspeciesdescription_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gpokemonspeciesdescription_bool_exp)]),
          () => ListBuilder<Gpokemonspeciesdescription_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gpokemonspeciesdescription_select_column)]),
          () => ListBuilder<Gpokemonspeciesdescription_select_column>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gpokemonspeciesflavortext_bool_exp)]),
          () => ListBuilder<Gpokemonspeciesflavortext_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gpokemonspeciesflavortext_bool_exp)]),
          () => ListBuilder<Gpokemonspeciesflavortext_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gpokemonspeciesflavortext_select_column)]),
          () => ListBuilder<Gpokemonspeciesflavortext_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemonspeciesname_bool_exp)]),
          () => ListBuilder<Gpokemonspeciesname_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemonspeciesname_bool_exp)]),
          () => ListBuilder<Gpokemonspeciesname_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gpokemonspeciesname_select_column)]),
          () => ListBuilder<Gpokemonspeciesname_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemonsprites_bool_exp)]),
          () => ListBuilder<Gpokemonsprites_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemonsprites_bool_exp)]),
          () => ListBuilder<Gpokemonsprites_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemonsprites_select_column)]),
          () => ListBuilder<Gpokemonsprites_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemonstat_bool_exp)]),
          () => ListBuilder<Gpokemonstat_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemonstat_bool_exp)]),
          () => ListBuilder<Gpokemonstat_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemonstat_select_column)]),
          () => ListBuilder<Gpokemonstat_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemonstatpast_bool_exp)]),
          () => ListBuilder<Gpokemonstatpast_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemonstatpast_bool_exp)]),
          () => ListBuilder<Gpokemonstatpast_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gpokemonstatpast_select_column)]),
          () => ListBuilder<Gpokemonstatpast_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemontype_bool_exp)]),
          () => ListBuilder<Gpokemontype_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemontype_bool_exp)]),
          () => ListBuilder<Gpokemontype_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemontype_select_column)]),
          () => ListBuilder<Gpokemontype_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemontypepast_bool_exp)]),
          () => ListBuilder<Gpokemontypepast_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gpokemontypepast_bool_exp)]),
          () => ListBuilder<Gpokemontypepast_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gpokemontypepast_select_column)]),
          () => ListBuilder<Gpokemontypepast_select_column>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Gregion_bool_exp)]),
          () => ListBuilder<Gregion_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Gregion_bool_exp)]),
          () => ListBuilder<Gregion_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gregionname_bool_exp)]),
          () => ListBuilder<Gregionname_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gregionname_bool_exp)]),
          () => ListBuilder<Gregionname_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gregionname_select_column)]),
          () => ListBuilder<Gregionname_select_column>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Gstat_bool_exp)]),
          () => ListBuilder<Gstat_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Gstat_bool_exp)]),
          () => ListBuilder<Gstat_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gstat_select_column)]),
          () => ListBuilder<Gstat_select_column>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Gstatname_bool_exp)]),
          () => ListBuilder<Gstatname_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Gstatname_bool_exp)]),
          () => ListBuilder<Gstatname_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gstatname_select_column)]),
          () => ListBuilder<Gstatname_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gsupercontestcombo_bool_exp)]),
          () => ListBuilder<Gsupercontestcombo_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gsupercontestcombo_bool_exp)]),
          () => ListBuilder<Gsupercontestcombo_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gsupercontestcombo_select_column)]),
          () => ListBuilder<Gsupercontestcombo_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gsupercontesteffect_bool_exp)]),
          () => ListBuilder<Gsupercontesteffect_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gsupercontesteffect_bool_exp)]),
          () => ListBuilder<Gsupercontesteffect_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gsupercontesteffectflavortext_bool_exp)]),
          () => ListBuilder<Gsupercontesteffectflavortext_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gsupercontesteffectflavortext_bool_exp)]),
          () => ListBuilder<Gsupercontesteffectflavortext_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(Gsupercontesteffectflavortext_select_column)
          ]),
          () => ListBuilder<Gsupercontesteffectflavortext_select_column>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Gtype_bool_exp)]),
          () => ListBuilder<Gtype_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Gtype_bool_exp)]),
          () => ListBuilder<Gtype_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gtype_select_column)]),
          () => ListBuilder<Gtype_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gtypeefficacy_bool_exp)]),
          () => ListBuilder<Gtypeefficacy_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gtypeefficacy_bool_exp)]),
          () => ListBuilder<Gtypeefficacy_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gtypeefficacy_select_column)]),
          () => ListBuilder<Gtypeefficacy_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gtypeefficacypast_bool_exp)]),
          () => ListBuilder<Gtypeefficacypast_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gtypeefficacypast_bool_exp)]),
          () => ListBuilder<Gtypeefficacypast_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gtypeefficacypast_select_column)]),
          () => ListBuilder<Gtypeefficacypast_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gtypegameindex_bool_exp)]),
          () => ListBuilder<Gtypegameindex_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gtypegameindex_bool_exp)]),
          () => ListBuilder<Gtypegameindex_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gtypegameindex_select_column)]),
          () => ListBuilder<Gtypegameindex_select_column>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Gtypename_bool_exp)]),
          () => ListBuilder<Gtypename_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Gtypename_bool_exp)]),
          () => ListBuilder<Gtypename_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gtypename_select_column)]),
          () => ListBuilder<Gtypename_select_column>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Gversion_bool_exp)]),
          () => ListBuilder<Gversion_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Gversion_bool_exp)]),
          () => ListBuilder<Gversion_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gversion_select_column)]),
          () => ListBuilder<Gversion_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gversiongroup_bool_exp)]),
          () => ListBuilder<Gversiongroup_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gversiongroup_bool_exp)]),
          () => ListBuilder<Gversiongroup_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gversiongroup_select_column)]),
          () => ListBuilder<Gversiongroup_select_column>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gversiongroupmovelearnmethod_bool_exp)]),
          () => ListBuilder<Gversiongroupmovelearnmethod_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gversiongroupmovelearnmethod_bool_exp)]),
          () => ListBuilder<Gversiongroupmovelearnmethod_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(Gversiongroupmovelearnmethod_select_column)
          ]),
          () => ListBuilder<Gversiongroupmovelearnmethod_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gversiongroupregion_bool_exp)]),
          () => ListBuilder<Gversiongroupregion_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gversiongroupregion_bool_exp)]),
          () => ListBuilder<Gversiongroupregion_bool_exp>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(Gversiongroupregion_select_column)]),
          () => ListBuilder<Gversiongroupregion_select_column>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gversionname_bool_exp)]),
          () => ListBuilder<Gversionname_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gversionname_bool_exp)]),
          () => ListBuilder<Gversionname_bool_exp>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(Gversionname_select_column)]),
          () => ListBuilder<Gversionname_select_column>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(String)]),
          () => ListBuilder<String>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(String)]),
          () => ListBuilder<String>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(String)]),
          () => ListBuilder<String>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(String)]),
          () => ListBuilder<String>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Gjsonb)]),
          () => ListBuilder<Gjsonb>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Gjsonb)]),
          () => ListBuilder<Gjsonb>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(bool)]),
          () => ListBuilder<bool>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(bool)]),
          () => ListBuilder<bool>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(int)]),
          () => ListBuilder<int>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(int)]),
          () => ListBuilder<int>()))
    .build();

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
