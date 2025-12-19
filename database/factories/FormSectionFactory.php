<?php

namespace Database\Factories;

use Illuminate\Database\Eloquent\Factories\Factory;

/**
 * @extends \Illuminate\Database\Eloquent\Factories\Factory<\App\Models\FormSection>
 */
class FormSectionFactory extends Factory
{
    /**
     * Define the model's default state.
     *
     * @return array<string, mixed>
     */
    public function definition(): array
    {

        return [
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
                'info_text' => 'I declare that the information provided above and in enclosed documents, images, and/or links is true and complete to the best of my knowledge and belief. I understand that if the information is found to be false or misleading or that materially relevant information has been withheld, my application will be deemed invalid.',
                'sort_order' => 7,
                'visible' => true,
                'conditions' => null,
            ],
        ];
    }
}
