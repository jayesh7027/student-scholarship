<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use App\Models\FormSection;

class FormSectionSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $sections = [
            [
                'name'   => 'personal_information',
                'label' =>'PERSONAL INFORMATION',
                'info_text' => '',
                'sort_order' => 1,
                'visible' => true,
                'conditions' => null,
            ],
            [
                'name'   => 'proposed_programme',
                'label' =>'PROPOSED PROGRAMME',
                'info_text' => '',
                'sort_order' => 2,
                'visible' => true,
                'conditions' => null,
            ],
            [
                'name'   => 'university_education',
                'label' =>'UNIVERSITY EDUCATION',
                'info_text' => '',
                'sort_order' => 3,
                'visible' => true,
                'conditions' => null,
            ],
            [
                'name'   => 'work_experience',
                'label' =>'WORK EXPERIENCE / PROJECTS PURSUED',
                'info_text' => '',
                'sort_order' => 4,
                'visible' => true,
                'conditions' => null,
            ],
            [
                'name'   => 'statement_of_purpose',
                'label' =>'STATEMENT OF PURPOSE',
                'info_text' => '',
                'sort_order' => 5,
                'visible' => true,
                'conditions' => null,
            ],
            [
                'name'   => 'references',
                'label' =>'REFERENCES',
                'info_text' => '',
                'sort_order' => 6,
                'visible' => true,
                'conditions' => null,
            ],
            [
                'name'   => 'declaration',
                'label' =>'DECLARATION',
                'info_text' => '',
                'sort_order' => 7,
                'visible' => true,
                'conditions' => null,
            ],
        ];

        foreach ($sections as $section) {
            FormSection::create($section);
        }
    }
}
