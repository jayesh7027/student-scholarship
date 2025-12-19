<?php

namespace App\Traits;

use Illuminate\Support\Facades\Validator;

trait ApiResponser {

    /**
     * Send a successful response.
     *
     * @param mixed $data
     * @param string $message
     * @param int $code
     * @return \Illuminate\Http\JsonResponse
     */
    public function sendResponse($data, $message, $code = 200) {
        $response = [
            'success' => true,
            'data' => $data,
            'message' => $message,
        ];
        return response()->json($response, 200);
    }
    
    /**
     * Send an error response.
     *
     * @param string $error
     * @param array $errorMessages
     * @param int $code
     * @return \Illuminate\Http\JsonResponse
     */
    public function sendError($error, $errorMessages = [], $code = 404) {
        $response = [
            'success' => false,
            'message' => $error,
        ];
        if (!empty($errorMessages)) {
            $response['data'] = $errorMessages;
        } else {
            $response['data'] = [];
        }
        return response()->json($response, $code);
    }

    /**
     * Handle operations with try-catch.
     *
     * @param callable $callback
     * @param string $errorMessage
     * @return \Illuminate\Http\JsonResponse
     */
    // Centralized try-catch error handling for controller actions.
    // Usage: return $this->handleWithTryCatch(function () { ... }, 'Custom error message');
    public function handleWithTryCatch(callable $callback, $errorMessage = 'Operation failed')
    {
        try {
            return $callback();
        } catch (\Exception $e) {
            return $this->sendError($errorMessage, ['error' => $e->getMessage()]);
        }
    }
    
}
