<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use App\Models\FormFieldRule;

class FormFieldRuleSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $fields = [
            //Personal Information
            [
                'source_field_key' => 'permanent_same_as',
                'target_field_key' => 'permanent_address',
                'rule_type' => 'check',
                'value' => 'Yes',
                'formula' => null,
                'action' => 'hide',
            ],
            [
                'source_field_key' => 'permanent_same_as',
                'target_field_key' => 'permanent_city',
                'rule_type' => 'check',
                'value' => 'Yes',
                'formula' => null,
                'action' => 'hide',
            ],
            [
                'source_field_key' => 'permanent_same_as',
                'target_field_key' => 'permanent_country',
                'rule_type' => 'check',
                'value' => 'Yes',
                'formula' => null,
                'action' => 'hide',
            ],
            [
                'source_field_key' => 'permanent_same_as',
                'target_field_key' => 'permanent_state',
                'rule_type' => 'check',
                'value' => 'Yes',
                'formula' => null,
                'action' => 'hide',
            ],
            [
                'source_field_key' => 'permanent_same_as',
                'target_field_key' => 'permanent_pin_code',
                'rule_type' => 'check',
                'value' => 'Yes',
                'formula' => null,
                'action' => 'hide',
            ],
            [
                'source_field_key' => 'heard_about',
                'target_field_key' => 'other_source',
                'rule_type' => 'check',
                'value' => 'Other',
                'formula' => null,
                'action' => 'show',
                'required' => 1,
            ],
            // PROPOSED PROGRAMME
            [
                'source_field_key' => 'degree',
                'target_field_key' => 'other_degree',
                'rule_type' => 'equals',
                'value' => 'Other',
                'formula' => null,
                'action' => 'show',
                'required' => 1,
            ],

            [
                'source_field_key' => 'date_from',
                'target_field_key' => 'date_to',
                'rule_type' => 'greater_than',
                'value' => '',
                'formula' => json_encode([
                    'message' => 'Duration of course is less than 6 months',
                    'type' => 'date_range',
                    'min_month' => 6,
                    'fields' => ['date_from', 'date_to']
                ]),
                'action' => 'show',
            ],
            [
                'source_field_key' => 'course_duration_mont',
                'target_field_key' => 'course_duration_mont',
                'rule_type' => 'month_diff',
                'value' => '',
                'formula' => json_encode([
                    'type' => 'month_diff',
                    'fields' => ['date_from', 'date_to'],
                ]),
                'action' => 'show',
            ],
            [
                'source_field_key' => 'course_duration_mont',
                'target_field_key' => 'living_allowance',
                'rule_type' => 'calculation',
                'value' => '',
                'formula' => json_encode([
                    'api' => 'api/countries',
                    'type' => 'calculation',
                    'expression' => 'monthly_allowance * course_duration_mont',
                    'fields' => ['monthly_allowance', 'course_duration_mont'],
                ]),
                'action' => 'show',
            ],
            [
                'source_field_key' => 'travel_allowance',
                'target_field_key' => 'travel_allowance',
                'rule_type' => 'calculation',
                'value' => '',
                'formula' => json_encode([
                    'api' => 'api/countries',
                    'type' => 'calculation',
                    'expression' => 'travel_allowance',
                    'fields' => ['travel_allowance'],
                ]),
                'action' => 'show',
            ],
            [
                'source_field_key' => 'total_allowance',
                'target_field_key' => 'total_allowance',
                'rule_type' => 'calculation',
                'value' => '',
                'formula' => json_encode([
                    'type' => 'calculation',
                    'expression' => 'total_tuition_fee + health_insurance + living_allowance + travel_allowance',
                    'fields' => ['total_tuition_fee', 'health_insurance', 'living_allowance', 'travel_allowance'],
                ]),
                'action' => 'show',
            ],
            [
                'source_field_key' => 'applied_grants',
                'target_field_key' => 'grants_concession',
                'rule_type' => 'check',
                'value' => 'Yes',
                'formula' => null,
                'action' => 'show',
            ],
            [
                'source_field_key' => 'grants_concession',
                'target_field_key' => 'grants_concession_am',
                'rule_type' => 'check',
                'value' => 'Yes',
                'formula' => null,
                'action' => 'show',
            ],
            [
                'source_field_key' => 'grants_concession',
                'target_field_key' => 'grant_proof',
                'rule_type' => 'check',
                'value' => 'Yes',
                'formula' => null,
                'action' => 'show',
            ],
            [
                'source_field_key' => 'other_sources',
                'target_field_key' => 'other_sources_amount',
                'rule_type' => 'check',
                'value' => 'Yes',
                'formula' => null,
                'action' => 'show',
            ],
            
            [
                'source_field_key' => 'other_sources',
                'target_field_key' => 'other_sources_fund_p',
                'rule_type' => 'check',
                'value' => 'Yes',
                'formula' => null,
                'action' => 'show',
            ],
            [
                'source_field_key' => 'expected_amount',
                'target_field_key' => 'expected_amount',
                'rule_type' => 'calculation',
                'value' => '',
                'formula' => json_encode([
                    'type' => 'calculation',
                    'expression' => 'grants_concession_am + other_sources_amount',
                    'fields' => ['grants_concession_am', 'other_sources_amount'],
                ]),
                'action' => 'show',
            ],
            //write a formula expected_amount -  total_allowance angular developer can do validate
            
            [
                'source_field_key' => 'fund_required',
                'target_field_key' => 'fund_required',
                'rule_type' => 'calculation',
                'value' => '',
                'formula' => json_encode([
                    'type' => 'calculation',
                    'expression' => 'expected_amount - total_allowance',
                    'fields' => ['expected_amount', 'total_allowance'],
                ]),
                'action' => 'show',
            ],
          
            [
                'source_field_key' => 'institute_test_score',
                'target_field_key' => 'toefl_score',
                'rule_type' => 'check',
                'value' => 'TOEFL',
                'formula' => null,
                'action' => 'show',
                'required' => 1
            ],
            [
                'source_field_key' => 'institute_test',
                'target_field_key' => 'toefl_upload',
                'rule_type' => 'check',
                'value' => 'TOEFL',
                'formula' => null,
                'action' => 'show',
                'required' => 1
            ],
            [
                'source_field_key' => 'institute_test',
                'target_field_key' => 'ielts_score',
                'rule_type' => 'check',
                'value' => 'IELTS',
                'formula' => null,
                'action' => 'show',
                'required' => 1
            ],
            [
                'source_field_key' => 'institute_test',
                'target_field_key' => 'ielts_upload',
                'rule_type' => 'check',
                'value' => 'IELTS',
                'formula' => null,
                'action' => 'show',
                'required' => 1
            ],
            [
                'source_field_key' => 'institute_test',
                'target_field_key' => 'gre_quantitative_sco',
                'rule_type' => 'check',
                'value' => 'GRE',
                'formula' => null,
                'action' => 'show',
                'required' => 1
            ],
            [
                'source_field_key' => 'institute_test',
                'target_field_key' => 'gre_verbal_score',
                'rule_type' => 'check',
                'value' => 'GRE',
                'formula' => null,
                'action' => 'show',
                'required' => 1
            ],
            [
                'source_field_key' => 'institute_test',
                'target_field_key' => 'gre_writing_score',
                'rule_type' => 'check',
                'value' => 'GRE',
                'formula' => null,
                'action' => 'show',
                'required' => 1
            ],
            [
                'source_field_key' => 'institute_test',
                'target_field_key' => 'gre_total_score',
                'rule_type' => 'check',
                'value' => 'GRE',
                'formula' => null,
                'action' => 'show',
                'required' => 1
            ],
            [
                'source_field_key' => 'institute_test',
                'target_field_key' => 'gre_upload',
                'rule_type' => 'check',
                'value' => 'GRE',
                'formula' => null,
                'action' => 'show',
                'required' => 1
            ],
            //University Education
            [
                'source_field_key' => 'ug_final_year_result_pending',
                'target_field_key' => 'qualification_infos',
                'rule_type' => 'check',
                'value' => 'Yes',
                'formula' => null,
                'action' => 'show',
                'required' => 1
            ],
            [
                'source_field_key' => 'ug_final_year_result',
                'target_field_key' => 'ug_past_score_type',
                'rule_type' => 'check',
                'value' => 'Yes',
                'formula' => null,
                'action' => 'show',
                'required' => 1
            ],
            [
                'source_field_key' => 'ug_final_year_result',
                'target_field_key' => 'perc_first_year',
                'rule_type' => 'check',
                'value' => 'Yes',
                'formula' => null,
                'action' => 'show',
                'required' => 1
            ],
            [
                'source_field_key' => 'ug_final_year_result',
                'target_field_key' => 'perc_sec_year',
                'rule_type' => 'check',
                'value' => 'Yes',
                'formula' => null,
                'action' => 'show',
                'required' => 1
            ],
            [
                'source_field_key' => 'ug_final_year_result',
                'target_field_key' => 'perc_third_year_appl',
                'rule_type' => 'check',
                'value' => 'Yes',
                'formula' => null,
                'action' => 'show',
            ],
            [
                'source_field_key' => 'ug_final_year_result',
                'target_field_key' => 'perc_fourth_year_app',
                'rule_type' => 'check',
                'value' => 'Yes',
                'formula' => null,
                'action' => 'show',
            ],
            [
                'source_field_key' => 'ug_final_year_result',
                'target_field_key' => 'perc_fifth_year_appl',
                'rule_type' => 'check',
                'value' => 'Yes',
                'formula' => null,
                'action' => 'show',
            ],
            [
                'source_field_key' => 'perc_third_year_appl',
                'target_field_key' => 'perc_third_year',
                'rule_type' => 'check',
                'value' => 'Yes',
                'formula' => null,
                'action' => 'show',
                'required' => 1
            ],
            [
                'source_field_key' => 'perc_fourth_year_app',
                'target_field_key' => 'perc_fourth_year',
                'rule_type' => 'check',
                'value' => 'Yes',
                'formula' => null,
                'action' => 'show',
                'required' => 1
            ],
            [
                'source_field_key' => 'perc_fifth_year_appl',
                'target_field_key' => 'perc_fifth_year',
                'rule_type' => 'check',
                'value' => 'Yes',
                'formula' => null,
                'action' => 'show',
                'required' => 1
            ],
            [
                'source_field_key' => 'ug_final_year_result',
                'target_field_key' => 'ug_marksheet_first',
                'rule_type' => 'check',
                'value' => 'Yes',
                'formula' => null,
                'action' => 'show',
                'required' => 1
            ],
            [
                'source_field_key' => 'ug_final_year_result',
                'target_field_key' => 'ug_marksheet_sec',
                'rule_type' => 'check',
                'value' => 'Yes',
                'formula' => null,
                'action' => 'show',
                'required' => 1
            ],
            [
                'source_field_key' => 'ug_final_year_result',
                'target_field_key' => 'ug_marksheet_third',
                'rule_type' => 'check',
                'value' => 'Yes',
                'formula' => null,
                'action' => 'show',
            ],
            [
                'source_field_key' => 'ug_final_year_result',
                'target_field_key' => 'ug_marksheet_fourth',
                'rule_type' => 'check',
                'value' => 'Yes',
                'formula' => null,
                'action' => 'show',
            ],
            [
                'source_field_key' => 'ug_final_year_result',
                'target_field_key' => 'ug_marksheet_fifth',
                'rule_type' => 'check',
                'value' => 'Yes',
                'formula' => null,
                'action' => 'show',
            ],
            //subject
            [
                'source_field_key' => 'subject',
                'target_field_key' => 'sub_portfolio_doc',
                'rule_type' => 'equals',
                'value' => json_encode([
                    'Architecture',
                    'Design',
                    'Graphic Design',
                    'Urban Planning',
                    'Conservation Any Arts Specialisation',
                    'Fine Arts'
                ]),
                'formula' => null,
                'action' => 'show',
                'required' => 1,
            ],

            [
                'source_field_key' => 'subject',
                'target_field_key' => 'sub_writing_sample',
                'rule_type' => 'equals',
                'value' => json_encode([
                    'English Literature',
                    'Journalism',
                    'Art History',
                    'Script Writing-Theatre'
                ]),
                'formula' => null,
                'action' => 'show',
                'required' => 1
            ],
            [
                'source_field_key' => 'subject',
                'target_field_key' => 'sub_portfolio_writing_sample',
                'rule_type' => 'equals',
                'value' => 'Media Studies',
                'formula' => null,
                'action' => 'show',
                'required' => 1
            ],
            [
                'source_field_key' => 'subject',
                'target_field_key' => 'sub_website_url',
                'rule_type' => 'equals',
                'value' => json_encode([
                    'Dance - Western or Contemporary',
                    'Theatre'
                ]),
                'formula' => null,
                'action' => 'show',
                'required' => 1
            ],
            [
                'source_field_key' => 'subject',
                'target_field_key' => 'sub_website_url',
                'rule_type' => 'equals',
                'value' => json_encode([
                    'Architecture',
                    'Design',
                    'Graphic Design',
                    'Urban Planning',
                    'Conservation Any Arts Specialisation',
                    'English Literature',
                    'Journalism',
                    'Art History'
                ]),
                'formula' => null,
                'action' => 'show'
            ],
            [
                'source_field_key' => 'subject',
                'target_field_key' => 'sub_video_url',
                'rule_type' => 'equals',
                'value' => json_encode([
                    'Music - Western Classical Vocal Only',
                    'Film Studies Documentary'
                ]),
                'formula' => null,
                'action' => 'show',
                'required' => 1
            ],

            [
                'source_field_key' => 'subject',
                'target_field_key' => 'sub_video_url',
                'rule_type' => 'equals',
                'value' => json_encode([
                    'Dance - Western or Contemporary',
                    'Theatre'
                ]),
                'formula' => null,
                'action' => 'show'
            ],
            [
                'source_field_key' => 'subject',
                'target_field_key' => 'sub_video_username',
                'rule_type' => 'equals',
                'value' => json_encode([
                    'Dance - Western or Contemporary',
                    'Theatre',
                    'Music - Western Classical Vocal Only',
                    'Film Studies Documentary'
                ]),
                'formula' => null,
                'action' => 'show',
            ],
            [
                'source_field_key' => 'subject',
                'target_field_key' => 'sub_video_password',
                'rule_type' => 'equals',
                'value' => json_encode([
                    'Dance - Western or Contemporary',
                    'Theatre',
                    'Music - Western Classical Vocal Only',
                    'Film Studies Documentary'
                ]),
                'formula' => null,
                'action' => 'show',
            ],
            //Statement of Purpose
            [
                'source_field_key' => 'prev_applied_scholar',
                'target_field_key' => 'prev_applied_year',
                'rule_type' => 'check',
                'value' => 'Yes',
                'formula' => null,
                'action' => 'show',
                'required' => 1
            ],
            [
                'source_field_key' => 'prev_applied_scholar',
                'target_field_key' => 'prev_applied_place',
                'rule_type' => 'check',
                'value' => 'Yes',
                'formula' => null,
                'action' => 'show',
                'required' => 1
            ],
             [
                'source_field_key' => 'received_other_grant',
                'target_field_key' => 'received_other_gran1',
                'rule_type' => 'check',
                'value' => 'Yes',
                'formula' => null,
                'action' => 'show',
                'required' => 1
            ],
            [
                'source_field_key' => 'received_other_grant',
                'target_field_key' => 'received_other_gran2',
                'rule_type' => 'check',
                'value' => 'Yes',
                'formula' => null,
                'action' => 'show',
                'required' => 1
            ],

        ];

        foreach ($fields as &$field) {
            if (!isset($field['required'])) $field['required'] = false;
        }
        foreach ($fields as $field) {
            FormFieldRule::create($field);
        }
    }
}
