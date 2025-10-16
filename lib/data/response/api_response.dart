// Importing an enum that defines the status of the API response: LOADING, COMPLETED, ERROR
import 'package:al_kabab/data/response/status.dart';

/// A generic class to handle API responses for any data type `T`.
/// It wraps the status, data, and any error message into one object.
class ApiResponse<T> {
  // Enum to track the current status: LOADING, COMPLETED, or ERROR
  Status? status;

  // The actual data received from the API. It can be any type T (e.g., List<User>, Product)
  T? data;

  // Message to hold error info or custom messages for debugging or display
  String? message;

  /// Constructor to initialize the ApiResponse with custom values
  ApiResponse(this.status, this.data, this.message);

  /// Named constructor for loading state
  /// Sets status to LOADING and leaves data/message as null
  ApiResponse.loading() : status = Status.LOADING;

  /// Named constructor for completed state
  /// Sets status to COMPLETED (you’ll set data manually later)
  ApiResponse.completed() : status = Status.COMPLETED;

  /// Named constructor for error state
  /// Sets status to ERROR (you’ll set message manually later)
  ApiResponse.error() : status = Status.ERROR;

  /// Override the toString() method for easier debugging/logging
  /// Returns a readable string of status, message, and data
  @override
  String toString() {
    return 'Status: $status\nMessage: $message\nData: $data';
  }
}
