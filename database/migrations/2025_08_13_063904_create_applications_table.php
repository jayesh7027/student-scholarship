<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('applications', function (Blueprint $table) {
            $table->uuid('id')->primary();
            //Personal Information
            $table->date('dob')->nullable();
            $table->string('first_name')->nullable();
            $table->string('middle_name')->nullable();
            $table->string('last_name')->nullable();
            $table->enum('gender', ['Male', 'Female', 'Other'])->nullable();
            $table->string('identity_proof')->nullable();
            $table->string('resume')->nullable();
            $table->string('photo')->nullable();
            $table->string('mobile_no', 10);
            $table->string('telephone_no', 10)->nullable();
            $table->string('email', 100)->nullable();
            $table->string('applicant_occupation', 100)->nullable();
            // Address for correspondence
            $table->text('address')->nullable();
            $table->string('city', 100)->nullable();
            $table->uuid('state')->nullable();
            $table->uuid('country')->nullable();
            $table->string('pin_code', 6)->nullable();
            // Permanent address
            $table->boolean('permanent_same_as')->default(false);
            $table->text('permanent_address')->nullable();
            $table->string('permanent_city', 100)->nullable();
            $table->uuid('permanent_state')->nullable();
            $table->uuid('permanent_country')->nullable();
            $table->string('permanent_pin_code', 6)->nullable();
            // Parent/Guardian info
            $table->string('parent_profession', 100)->nullable();
            // Marketing / source info
            $table->json('heard_about')->nullable(); // multiple checkbox options
            $table->string('other_source', 100)->nullable();

            //programme
            $table->tinyInteger('admission_conditional')->nullable();
            $table->string('institution_name', 255)->nullable();

            // proposed_city - text
            $table->string('proposed_city', 100)->nullable();

            // proposed_country - select
            $table->uuid('proposed_country')->nullable();

            // offer_letter - file
            $table->string('offer_letter')->nullable();

            // subject - select
            $table->uuid('subject')->nullable();

            // degree - text
            $table->string('degree')->nullable();

            // course_name - text
            $table->string('course_name', 100)->nullable();
            $table->string('other_degree')->nullable();

            // university_address - textarea
            $table->text('university_address')->nullable();

            // proposed_pin_code - number
            $table->string('proposed_pin_code', 6)->nullable();

            // date_from - date
            $table->date('date_from')->nullable();

            // date_to - date
            $table->date('date_to')->nullable();

            // course_duration_months - number
            $table->integer('course_duration_months')->nullable();

            // total_tuition_fee - number
            $table->decimal('total_tuition_fee', 15, 2)->nullable();

            // health_insurance - number
            $table->decimal('health_insurance', 15, 2)->nullable();

            // living_allowance - number
            $table->decimal('living_allowance', 15, 2)->nullable();

            // travel_allowance - number
            $table->decimal('travel_allowance', 15, 2)->nullable();

            // fee_statement - file
            $table->string('fee_statement')->nullable();

            // total_allowance - number
            $table->decimal('total_allowance', 15, 2)->nullable();

            // applied_grants - radio
            $table->tinyInteger('applied_grants')->nullable();
            $table->tinyInteger('grants_concession')->nullable();
            $table->decimal('grants_concession_amount', 15, 2)->nullable();
            $table->string('grant_proof')->nullable();
             // other_sources - radio
            $table->tinyInteger('other_sources')->nullable();
            $table->decimal('other_sources_amount', 15, 2)->nullable();
            $table->string('other_sources_fund_proof')->nullable();

            // grant_amount - number
            $table->decimal('expected_amount', 15, 2)->nullable();
            $table->decimal('fund_required', 15, 2)->nullable();
           
            // institute_test_scores - checkbox
            $table->enum('institute_test_scores', ['TOEFL', 'IELTS', 'GRE'])->nullable();

            // toefl_score - text
            $table->string('toefl_score', 10)->nullable();

            // toefl_upload - file
            $table->string('toefl_upload')->nullable();

            // ielts_score - text
            $table->string('ielts_score', 10)->nullable();

            // ielts_upload - file
            $table->string('ielts_upload')->nullable();

            // gre_quant_score - text
            $table->string('gre_quantitative_score', 10)->nullable();

            // gre_verbal_score - text
            $table->string('gre_verbal_score', 10)->nullable();

            // gre_writing_score - text
            $table->string('gre_writing_score', 10)->nullable();

            // gre_total_score - text
            $table->string('gre_total_score', 10)->nullable();
            $table->string('gre_upload')->nullable();

            //statement
            $table->text('purposed_course_desc')->nullable();

            $table->tinyInteger('prev_applied_scholarship')->nullable();
            $table->year('prev_applied_year')->nullable();
            $table->string('prev_applied_place',50)->nullable();
            $table->tinyInteger('living_continuously')->nullable();
            $table->tinyInteger('received_other_grant')->nullable();
            $table->year('received_other_grant_year')->nullable();
            $table->string('received_other_grant_name',100)->nullable();
            //declaration
            $table->string('sign_first_name')->nullable();
            $table->string('sign_last_name')->nullable();
            $table->date('sign_date')->nullable();
            $table->string('sign_place',50)->nullable();
            $table->integer('application_status_id')->nullable();
            $table->year('year')->nullable();
            $table->timestamps();
            $table->softDeletes();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('applications');
    }
};
