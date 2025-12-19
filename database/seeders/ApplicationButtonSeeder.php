<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\ApplicationButton;

class ApplicationButtonSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $buttons = [
            ['label' => 'Approve', 'action' => 'approve', 'btn_class' => 'btn-warning', 'status' => true, 'sort_order' => 1],
            ['label' => 'Not Applicable', 'action' => 'not_applicable', 'btn_class' => 'btn-danger', 'status' => true, 'sort_order' => 2],
            ['label' => 'Reject', 'action' => 'reject', 'btn_class' => 'btn-danger', 'status' => true, 'sort_order' => 3],
            ['label' => 'Edit', 'action' => 'edit', 'btn_class' => 'btn-warning', 'status' => true, 'sort_order' => 4],
            ['label' => 'PDF', 'action' => 'pdf', 'btn_class' => 'btn-success', 'status' => true, 'sort_order' => 5],
            ['label' => 'PDF without attachment', 'action' => 'pdf_without_attachment', 'btn_class' => 'btn-success', 'status' => true, 'sort_order' => 6],
            ['label' => 'Revert', 'action' => 'revert', 'btn_class' => 'btn-success', 'status' => true, 'sort_order' => 7],
            ['label' => 'Application withdrawn', 'action' => 'withdraw', 'btn_class' => 'btn-warning', 'status' => true, 'sort_order' => 8],
        ];

        foreach ($buttons as $button) {
            ApplicationButton::create($button);
        }
    }
}
