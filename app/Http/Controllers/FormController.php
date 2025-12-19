<?php

namespace App\Http\Controllers;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;
use App\Http\Requests\FormRuleRequest;
use App\Models\FormSection;
use App\Models\FormFieldRule;
use App\Models\FormField;

class FormController extends Controller
{
    
    // Display a listing of forms.
    public function index(Request $request)
    {   //order by sort_order ASC FOrmSectin and formFields sort_order ASC
        $sections = FormSection::with(['formFields' => function ($query) {
            $query->orderBy('sort_order', 'ASC');
        }])->orderBy('sort_order', 'ASC')->get();

        // Convert validation string to array for each form field
        $sections->each(function ($section) {
            $section->formFields->each(function ($field) {
                if (isset($field->validation) && is_string($field->validation)) {
                    $decoded = json_decode($field->validation, true);
                    if (json_last_error() === JSON_ERROR_NONE) {
                        $field->validation = $decoded;
                    }
                }
                if (isset($field->options) && is_string($field->options)) {
                    $decoded = json_decode($field->options, true);
                    if (json_last_error() === JSON_ERROR_NONE) {
                        $field->options = $decoded;
                    }
                }
                if (isset($field->attributes) && is_string($field->attributes)) {
                    $decoded = json_decode($field->attributes, true);
                    if (json_last_error() === JSON_ERROR_NONE) {
                        $field->attributes = $decoded;
                    }
                }
            });
        });

        return $this->sendResponse($sections, 'Forms configuration.');
    }

    // Display rules for a FormFieldRule model
    public function showFieldRules(Request $request)
    {
        $fieldRules = FormFieldRule::get();
        $fieldRules->each(function ($rule) {
            if (isset($rule->formula) && is_string($rule->formula)) {
                $decoded = json_decode($rule->formula, true);
                if (json_last_error() === JSON_ERROR_NONE) {
                    $rule->formula = $decoded;
                }
            }
            if (isset($rule->value) && is_string($rule->value)) {
                $decoded = json_decode($rule->value, true);
                if (json_last_error() === JSON_ERROR_NONE) {
                    $rule->value = $decoded;
                }
            }
        });

        return $this->sendResponse($fieldRules, 'Form field rules.');

    }

    // Update a FormFieldRule
    public function updateFieldRules(Request $request)
    {
        return $this->handleWithTryCatch(function () use ($request) {
            $rulesArray = $request->input('rules'); // expects an array of rules
            if (!is_array($rulesArray)) {
                return $this->sendError('Invalid input: rules must be an array.', 422);
            }

            $updated = [];
            foreach ($rulesArray as $ruleData) {
                if (!isset($ruleData['id'])) continue;
                $rule = FormFieldRule::find($ruleData['id']);
                if (!$rule) continue;

                // Validate each rule (you can use FormRuleRequest::rules() for reference)
                $validator = \Validator::make($ruleData, (new \App\Http\Requests\FormRuleRequest())->rules(), (new \App\Http\Requests\FormRuleRequest())->messages());
                if ($validator->fails()) {
                    $updated[] = [
                        'id' => $ruleData['id'],
                        'errors' => $validator->errors()->all()
                    ];
                    continue;
                }
                $validated = $validator->validated();

                // If formula or value are arrays, encode them as JSON
                if (isset($validated['formula']) && is_array($validated['formula'])) {
                    $validated['formula'] = json_encode($validated['formula']);
                }
                if (isset($validated['value']) && is_array($validated['value'])) {
                    $validated['value'] = json_encode($validated['value']);
                }

                $rule->update($validated);

                // Decode formula and value for response
                if (isset($rule->formula) && is_string($rule->formula)) {
                    $decoded = json_decode($rule->formula, true);
                    if (json_last_error() === JSON_ERROR_NONE) {
                        $rule->formula = $decoded;
                    }
                }
                if (isset($rule->value) && is_string($rule->value)) {
                    $decoded = json_decode($rule->value, true);
                    if (json_last_error() === JSON_ERROR_NONE) {
                        $rule->value = $decoded;
                    }
                }
                $updated[] = $rule;
            }
            return $this->sendResponse($updated, 'Form field rules updated successfully.');
        }, 'Form field rules update failed');
    }

    //identifier dropdown from FormField model
    public function getIdentifierDropdown()
    {
        $identifiers = FormField::pluck('identifier');
        return $this->sendResponse($identifiers, 'Form field identifiers retrieved successfully.');
    }

}







