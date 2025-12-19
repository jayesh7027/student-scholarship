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
        Schema::create('application_education_details', function (Blueprint $table) {
            $table->uuid('id')->primary();
            $table->uuid('education_id')->nullable();
            
            //if select No: ug_final_year_result_pending
            $table->string('ug_degree')->nullable();
            $table->year('ug_final_year')->nullable();
            $table->string('ug_university')->nullable();
            $table->string('ug_subject',100)->nullable();
            $table->string('ug_score_type',10)->nullable();
            $table->string('ug_score',10)->nullable();
            $table->uuid('ug_country')->nullable();
            $table->uuid('ug_state')->nullable();
            $table->string('ug_city',100)->nullable();
            $table->text('ug_university_address')->nullable();
            $table->string('ug_final_year_marksheet')->nullable();
            $table->string('ug_back_in_india')->nullable();
            //if select Yes: ug_final_year_result_pending
            $table->string('ug_past_score_type',10)->nullable();
            $table->decimal('perc_first_year', 15, 2)->nullable();
            $table->decimal('perc_sec_year', 15, 2)->nullable();
            $table->tinyInteger('perc_third_year_applicable')->nullable();
            $table->decimal('perc_third_year', 15, 2)->nullable();
            $table->tinyInteger('perc_fourth_year_applicable')->nullable();
            $table->decimal('perc_fourth_year', 15, 2)->nullable();
            $table->tinyInteger('perc_fifth_year_applicable')->nullable();
            $table->decimal('perc_fifth_year', 15, 2)->nullable();
            $table->string('ug_marksheet_first')->nullable();
            $table->string('ug_marksheet_sec')->nullable();
            $table->string('ug_marksheet_third')->nullable();
            $table->string('ug_marksheet_fourth')->nullable();
            $table->string('ug_marksheet_fifth')->nullable();
            $table->timestamps();
            $table->softDeletes();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('application_education_details');
    }
};
