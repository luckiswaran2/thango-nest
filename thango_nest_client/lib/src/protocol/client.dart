/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:thango_nest_client/src/protocol/canvas/canvas_assignment.dart'
    as _irb2k0a1;
import 'package:thango_nest_client/src/protocol/canvas/canvas_event.dart'
    as _ipz4fbl5;
import 'package:thango_nest_client/src/protocol/canvas/canvas_snapshot.dart'
    as _irth2ccp;
import 'package:thango_nest_client/src/protocol/canvas/canvas_stroke.dart'
    as _ias1gi3s;
import 'package:thango_nest_client/src/protocol/common/activity_type.dart'
    as _ib8jp7ez;
import 'package:thango_nest_client/src/protocol/concert/concert_snapshot.dart'
    as _ibxt4j2n;
import 'package:thango_nest_client/src/protocol/concert/concert_stream_event.dart'
    as _isov2dib;
import 'package:thango_nest_client/src/protocol/greetings/greeting.dart'
    as _i6jyebho;
import 'package:thango_nest_client/src/protocol/quest/quest_clue.dart'
    as _icd3xnil;
import 'package:thango_nest_client/src/protocol/quest/quest_event.dart'
    as _if78x64f;
import 'package:thango_nest_client/src/protocol/quest/quest_snapshot.dart'
    as _igcfnw4v;
import 'package:thango_nest_client/src/protocol/rooms/participant.dart'
    as _iqltal3w;
import 'package:thango_nest_client/src/protocol/rooms/room.dart' as _iogdompn;
import 'package:thango_nest_client/src/protocol/rooms/room_event.dart'
    as _ipw9pbw1;
import 'package:thango_nest_client/src/protocol/rooms/room_join_result.dart'
    as _iy9x9st9;
import 'package:thango_nest_client/src/protocol/rooms/room_snapshot.dart'
    as _ialpfd84;
import 'package:thango_nest_client/src/protocol/spark/spark_event.dart'
    as _i06erfez;
import 'package:thango_nest_client/src/protocol/spark/spark_snapshot.dart'
    as _iew08biy;
import 'package:thango_nest_client/src/protocol/spark/spark_transfer.dart'
    as _i5sr2xjk;
import 'package:thango_nest_client/src/protocol/tug/tug_event.dart'
    as _iptvy4rb;
import 'package:thango_nest_client/src/protocol/tug/tug_snapshot.dart'
    as _i6bm2tl5;
import 'package:thango_nest_client/src/protocol/tug/tug_team_member.dart'
    as _irfhopf8;
import 'protocol.dart' as _il2as5qe;

/// By extending [EmailOtpIdpBaseEndpoint], the email identity provider
/// endpoints, including the passwordless sign-in with one-time passwords, are
/// made available on the server and enable the corresponding sign-in widget on
/// the client.
///
/// Extend [EmailIdpBaseEndpoint] instead for the password based sign-in only.
/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailOtpIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Starts a passwordless login by sending a one-time password to [email].
  ///
  /// The code is sent whether or not an account is registered for the email.
  /// If none is, verifying the code lets the user create a new account.
  ///
  /// Always returns a login request ID, which must be passed to
  /// [verifyOtpLoginCode] together with the one-time password.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the email is
  ///   not valid.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  ///   one-time passwords have been requested for the email.
  @override
  _ida.Future<_isc.UuidValue> startOtpLogin({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startOtpLogin',
        {'email': email},
      );

  /// Verifies a one-time password and returns a token to complete the login.
  ///
  /// If [EmailAccountOtpVerificationResult.accountExists] is `true`, pass the
  /// token to [finishOtpLogin] to sign in. Otherwise, have the user accept the
  /// terms (and optionally set a password if
  /// [EmailAccountOtpVerificationResult.allowPassword] is `true`) and pass it
  /// to [finishOtpRegistration] to create the account.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts to verify the code.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists for
  ///   the given [otpLoginRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<_iaic.EmailAccountOtpVerificationResult> verifyOtpLoginCode({
    required _isc.UuidValue otpLoginRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<_iaic.EmailAccountOtpVerificationResult>(
    'emailIdp',
    'verifyOtpLoginCode',
    {
      'otpLoginRequestId': otpLoginRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a passwordless login for an existing account and returns a new
  /// session.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or no account exists for the email.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpLogin({
    required String otpLoginToken,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpLogin',
    {'otpLoginToken': otpLoginToken},
  );

  /// Completes a passwordless login for an email without an account, by
  /// creating a new auth user with a profile and attaching the verified email
  /// to it.
  ///
  /// Must only be called after the user accepted the terms. The [password] is
  /// optional, and may only be set if
  /// [EmailAccountOtpVerificationResult.allowPassword] was `true`.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if a password is
  ///   given but not allowed, or it does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or an account already exists for the email.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpRegistration({
    required String otpLoginToken,
    String? password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpRegistration',
    {
      'otpLoginToken': otpLoginToken,
      'password': password,
    },
  );

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Returns an account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  ///
  /// Throws an [EmailAccountRequestException] with reason
  /// [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  /// registrations have been started for [email] within the configured
  /// timeframe.
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _iacc.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// If [refreshToken] is omitted, cookie-mode web clients fall back to the
  /// configured HttpOnly refresh cookie. When neither source is present this
  /// throws [RefreshTokenNotFoundException], the same public "no usable refresh
  /// credential" exception used for unknown refresh tokens.
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _ida.Future<_iacc.AuthSuccess> refreshAccessToken({String? refreshToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'jwtRefresh',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
        authenticated: false,
      );
}

/// Collaborative Blind-Canvas endpoint with server-validated region bounds.
/// {@category Endpoint}
class EndpointCanvas extends _isc.EndpointRef {
  EndpointCanvas(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'canvas';

  /// Starts a Blind-Canvas session and assigns sections to active players (host only).
  _ida.Future<_irth2ccp.CanvasSnapshot> startCanvasSession({
    required int roomId,
    required String sessionToken,
    required String promptTitle,
  }) => caller.callServerEndpoint<_irth2ccp.CanvasSnapshot>(
    'canvas',
    'startCanvasSession',
    {
      'roomId': roomId,
      'sessionToken': sessionToken,
      'promptTitle': promptTitle,
    },
  );

  /// Gets the latest snapshot (hides other players' strokes until reveal).
  _ida.Future<_irth2ccp.CanvasSnapshot> getCanvasSnapshot({
    required int roomId,
    required String sessionToken,
  }) => caller.callServerEndpoint<_irth2ccp.CanvasSnapshot>(
    'canvas',
    'getCanvasSnapshot',
    {
      'roomId': roomId,
      'sessionToken': sessionToken,
    },
  );

  /// Returns or lazily assigns the caller's canvas section (for late joiners).
  _ida.Future<_irb2k0a1.CanvasAssignment> getCanvasAssignment({
    required int roomId,
    required String sessionToken,
  }) => caller.callServerEndpoint<_irb2k0a1.CanvasAssignment>(
    'canvas',
    'getCanvasAssignment',
    {
      'roomId': roomId,
      'sessionToken': sessionToken,
    },
  );

  /// Submits a stroke normalized to `[0, 1]` coordinates within the caller's section.
  _ida.Future<_ias1gi3s.CanvasStroke> submitCanvasStroke({
    required int roomId,
    required String sessionToken,
    required String pointsJson,
    required int strokeColor,
    required double strokeWidth,
  }) => caller.callServerEndpoint<_ias1gi3s.CanvasStroke>(
    'canvas',
    'submitCanvasStroke',
    {
      'roomId': roomId,
      'sessionToken': sessionToken,
      'pointsJson': pointsJson,
      'strokeColor': strokeColor,
      'strokeWidth': strokeWidth,
    },
  );

  /// Returns strokes permitted for the caller.
  _ida.Future<List<_ias1gi3s.CanvasStroke>> getCanvasStrokes({
    required int roomId,
    required String sessionToken,
  }) => caller.callServerEndpoint<List<_ias1gi3s.CanvasStroke>>(
    'canvas',
    'getCanvasStrokes',
    {
      'roomId': roomId,
      'sessionToken': sessionToken,
    },
  );

  /// Marks the caller's assigned section as completed.
  _ida.Future<_irb2k0a1.CanvasAssignment> markSectionCompleted({
    required int roomId,
    required String sessionToken,
  }) => caller.callServerEndpoint<_irb2k0a1.CanvasAssignment>(
    'canvas',
    'markSectionCompleted',
    {
      'roomId': roomId,
      'sessionToken': sessionToken,
    },
  );

  /// Reveals the assembled artwork simultaneously to everyone (host only).
  _ida.Future<_irth2ccp.CanvasSnapshot> revealCanvas({
    required int roomId,
    required String sessionToken,
  }) => caller.callServerEndpoint<_irth2ccp.CanvasSnapshot>(
    'canvas',
    'revealCanvas',
    {
      'roomId': roomId,
      'sessionToken': sessionToken,
    },
  );

  /// Ends the Blind-Canvas session (host only).
  _ida.Future<_irth2ccp.CanvasSnapshot> endCanvasSession({
    required int roomId,
    required String sessionToken,
  }) => caller.callServerEndpoint<_irth2ccp.CanvasSnapshot>(
    'canvas',
    'endCanvasSession',
    {
      'roomId': roomId,
      'sessionToken': sessionToken,
    },
  );

  /// Real-time Blind-Canvas stream (filters strokes for blind privacy until reveal).
  _ida.Stream<_ipz4fbl5.CanvasEvent> watchCanvas({
    required int roomId,
    required String sessionToken,
  }) =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_ipz4fbl5.CanvasEvent>,
        _ipz4fbl5.CanvasEvent
      >(
        'canvas',
        'watchCanvas',
        {
          'roomId': roomId,
          'sessionToken': sessionToken,
        },
        {},
      );
}

/// Synchronized Concert Mode endpoint broadcasting timing and wave configs.
/// {@category Endpoint}
class EndpointConcert extends _isc.EndpointRef {
  EndpointConcert(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'concert';

  /// Starts a synchronized Concert Mode session (host only).
  _ida.Future<_ibxt4j2n.ConcertSnapshot> startConcert({
    required int roomId,
    required String sessionToken,
    required String pattern,
    required int primaryColor,
    required int secondaryColor,
    required double intensity,
    required int beatIntervalMs,
  }) => caller.callServerEndpoint<_ibxt4j2n.ConcertSnapshot>(
    'concert',
    'startConcert',
    {
      'roomId': roomId,
      'sessionToken': sessionToken,
      'pattern': pattern,
      'primaryColor': primaryColor,
      'secondaryColor': secondaryColor,
      'intensity': intensity,
      'beatIntervalMs': beatIntervalMs,
    },
  );

  /// Gets the latest Concert Mode snapshot with server clock reference.
  _ida.Future<_ibxt4j2n.ConcertSnapshot> getConcertSnapshot({
    required int roomId,
    required String sessionToken,
  }) => caller.callServerEndpoint<_ibxt4j2n.ConcertSnapshot>(
    'concert',
    'getConcertSnapshot',
    {
      'roomId': roomId,
      'sessionToken': sessionToken,
    },
  );

  /// Changes the room-wide light animation pattern (host only).
  _ida.Future<_ibxt4j2n.ConcertSnapshot> changeConcertPattern({
    required int roomId,
    required String sessionToken,
    required String pattern,
  }) => caller.callServerEndpoint<_ibxt4j2n.ConcertSnapshot>(
    'concert',
    'changeConcertPattern',
    {
      'roomId': roomId,
      'sessionToken': sessionToken,
      'pattern': pattern,
    },
  );

  /// Changes the primary and secondary palette colors (host only).
  _ida.Future<_ibxt4j2n.ConcertSnapshot> changeConcertColor({
    required int roomId,
    required String sessionToken,
    required int primaryColor,
    required int secondaryColor,
  }) => caller.callServerEndpoint<_ibxt4j2n.ConcertSnapshot>(
    'concert',
    'changeConcertColor',
    {
      'roomId': roomId,
      'sessionToken': sessionToken,
      'primaryColor': primaryColor,
      'secondaryColor': secondaryColor,
    },
  );

  /// Updates intensity and smooth beat interval (host only).
  _ida.Future<_ibxt4j2n.ConcertSnapshot> setConcertIntensity({
    required int roomId,
    required String sessionToken,
    required double intensity,
    int? beatIntervalMs,
  }) => caller.callServerEndpoint<_ibxt4j2n.ConcertSnapshot>(
    'concert',
    'setConcertIntensity',
    {
      'roomId': roomId,
      'sessionToken': sessionToken,
      'intensity': intensity,
      'beatIntervalMs': beatIntervalMs,
    },
  );

  /// Schedules a synchronized wave burst across all devices (host only).
  _ida.Future<_ibxt4j2n.ConcertSnapshot> scheduleConcertWave({
    required int roomId,
    required String sessionToken,
    required int delayMs,
    required String waveLabel,
  }) => caller.callServerEndpoint<_ibxt4j2n.ConcertSnapshot>(
    'concert',
    'scheduleConcertWave',
    {
      'roomId': roomId,
      'sessionToken': sessionToken,
      'delayMs': delayMs,
      'waveLabel': waveLabel,
    },
  );

  _ida.Future<_ibxt4j2n.ConcertSnapshot> pauseConcert({
    required int roomId,
    required String sessionToken,
  }) => caller.callServerEndpoint<_ibxt4j2n.ConcertSnapshot>(
    'concert',
    'pauseConcert',
    {
      'roomId': roomId,
      'sessionToken': sessionToken,
    },
  );

  _ida.Future<_ibxt4j2n.ConcertSnapshot> resumeConcert({
    required int roomId,
    required String sessionToken,
  }) => caller.callServerEndpoint<_ibxt4j2n.ConcertSnapshot>(
    'concert',
    'resumeConcert',
    {
      'roomId': roomId,
      'sessionToken': sessionToken,
    },
  );

  _ida.Future<_ibxt4j2n.ConcertSnapshot> endConcert({
    required int roomId,
    required String sessionToken,
  }) => caller.callServerEndpoint<_ibxt4j2n.ConcertSnapshot>(
    'concert',
    'endConcert',
    {
      'roomId': roomId,
      'sessionToken': sessionToken,
    },
  );

  /// Real-time Concert Mode stream with server timestamp snapshot for clock sync.
  _ida.Stream<_isov2dib.ConcertStreamEvent> watchConcert({
    required int roomId,
    required String sessionToken,
  }) =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_isov2dib.ConcertStreamEvent>,
        _isov2dib.ConcertStreamEvent
      >(
        'concert',
        'watchConcert',
        {
          'roomId': roomId,
          'sessionToken': sessionToken,
        },
        {},
      );
}

/// Participant membership, presence, leave, and host removal endpoint.
/// {@category Endpoint}
class EndpointParticipant extends _isc.EndpointRef {
  EndpointParticipant(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'participant';

  /// Returns all active (non-removed) participants for the room.
  _ida.Future<List<_iqltal3w.Participant>> getParticipants({
    required int roomId,
    required String sessionToken,
  }) => caller.callServerEndpoint<List<_iqltal3w.Participant>>(
    'participant',
    'getParticipants',
    {
      'roomId': roomId,
      'sessionToken': sessionToken,
    },
  );

  /// Updates the caller's presence flag and heartbeat timestamp.
  _ida.Future<_iqltal3w.Participant> updateParticipantPresence({
    required int roomId,
    required String sessionToken,
    required bool isConnected,
  }) => caller.callServerEndpoint<_iqltal3w.Participant>(
    'participant',
    'updateParticipantPresence',
    {
      'roomId': roomId,
      'sessionToken': sessionToken,
      'isConnected': isConnected,
    },
  );

  /// Leaves the room willingly.
  _ida.Future<void> leaveRoom({
    required int roomId,
    required String sessionToken,
  }) => caller.callServerEndpoint<void>(
    'participant',
    'leaveRoom',
    {
      'roomId': roomId,
      'sessionToken': sessionToken,
    },
  );

  /// Removes a participant from the room (host only).
  _ida.Future<_ialpfd84.RoomSnapshot> removeParticipant({
    required int roomId,
    required String sessionToken,
    required int participantId,
  }) => caller.callServerEndpoint<_ialpfd84.RoomSnapshot>(
    'participant',
    'removeParticipant',
    {
      'roomId': roomId,
      'sessionToken': sessionToken,
      'participantId': participantId,
    },
  );
}

/// Privacy-enforced CrowdQuest (One-Secret-Per-Phone) endpoint.
///
/// Unrevealed clues and `answerHash` / `answerReveal` are NEVER included in
/// snapshots returned to players.
/// {@category Endpoint}
class EndpointQuest extends _isc.EndpointRef {
  EndpointQuest(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'quest';

  /// Creates and assigns a CrowdQuest mystery from a template or custom input (host only).
  _ida.Future<_igcfnw4v.QuestSnapshot> createQuest({
    required int roomId,
    required String sessionToken,
    String? templateId,
    String? customTitle,
    String? customDescription,
    String? customAnswer,
    List<String>? customClues,
    required int maxGuesses,
  }) => caller.callServerEndpoint<_igcfnw4v.QuestSnapshot>(
    'quest',
    'createQuest',
    {
      'roomId': roomId,
      'sessionToken': sessionToken,
      'templateId': templateId,
      'customTitle': customTitle,
      'customDescription': customDescription,
      'customAnswer': customAnswer,
      'customClues': customClues,
      'maxGuesses': maxGuesses,
    },
  );

  /// Convenience alias to start the default mystery.
  _ida.Future<_igcfnw4v.QuestSnapshot> startQuest({
    required int roomId,
    required String sessionToken,
    String? templateId,
  }) => caller.callServerEndpoint<_igcfnw4v.QuestSnapshot>(
    'quest',
    'startQuest',
    {
      'roomId': roomId,
      'sessionToken': sessionToken,
      'templateId': templateId,
    },
  );

  /// Returns the public snapshot (never includes unrevealed clues or answer hash).
  _ida.Future<_igcfnw4v.QuestSnapshot> getQuestSnapshot({
    required int roomId,
    required String sessionToken,
  }) => caller.callServerEndpoint<_igcfnw4v.QuestSnapshot>(
    'quest',
    'getQuestSnapshot',
    {
      'roomId': roomId,
      'sessionToken': sessionToken,
    },
  );

  /// Returns ONLY the secret clue(s) assigned to the authenticated caller.
  _ida.Future<List<_icd3xnil.QuestClue>> getMySecretClue({
    required int roomId,
    required String sessionToken,
  }) => caller.callServerEndpoint<List<_icd3xnil.QuestClue>>(
    'quest',
    'getMySecretClue',
    {
      'roomId': roomId,
      'sessionToken': sessionToken,
    },
  );

  /// Submits a team guess and validates it against the server-only SHA-256 hash.
  _ida.Future<_igcfnw4v.QuestSnapshot> submitQuestGuess({
    required int roomId,
    required String sessionToken,
    required String answer,
  }) => caller.callServerEndpoint<_igcfnw4v.QuestSnapshot>(
    'quest',
    'submitQuestGuess',
    {
      'roomId': roomId,
      'sessionToken': sessionToken,
      'answer': answer,
    },
  );

  _ida.Future<_igcfnw4v.QuestSnapshot> getQuestStatus({
    required int roomId,
    required String sessionToken,
  }) => caller.callServerEndpoint<_igcfnw4v.QuestSnapshot>(
    'quest',
    'getQuestStatus',
    {
      'roomId': roomId,
      'sessionToken': sessionToken,
    },
  );

  /// Reveals all clues and the answer to the whole room (host only).
  _ida.Future<_igcfnw4v.QuestSnapshot> revealQuestAnswer({
    required int roomId,
    required String sessionToken,
  }) => caller.callServerEndpoint<_igcfnw4v.QuestSnapshot>(
    'quest',
    'revealQuestAnswer',
    {
      'roomId': roomId,
      'sessionToken': sessionToken,
    },
  );

  /// Ends the CrowdQuest session (host only).
  _ida.Future<_igcfnw4v.QuestSnapshot> endQuest({
    required int roomId,
    required String sessionToken,
  }) => caller.callServerEndpoint<_igcfnw4v.QuestSnapshot>(
    'quest',
    'endQuest',
    {
      'roomId': roomId,
      'sessionToken': sessionToken,
    },
  );

  /// Real-time CrowdQuest stream (never emits private clues or answer hashes).
  _ida.Stream<_if78x64f.QuestEvent> watchQuest({
    required int roomId,
    required String sessionToken,
  }) =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_if78x64f.QuestEvent>,
        _if78x64f.QuestEvent
      >(
        'quest',
        'watchQuest',
        {
          'roomId': roomId,
          'sessionToken': sessionToken,
        },
        {},
      );
}

/// Core room lifecycle and real-time room synchronization endpoint.
/// {@category Endpoint}
class EndpointRoom extends _isc.EndpointRef {
  EndpointRoom(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'room';

  /// Creates a new room and registers the caller as its authoritative host.
  _ida.Future<_iy9x9st9.RoomJoinResult> createRoom({
    required String roomName,
    required String hostNickname,
  }) => caller.callServerEndpoint<_iy9x9st9.RoomJoinResult>(
    'room',
    'createRoom',
    {
      'roomName': roomName,
      'hostNickname': hostNickname,
    },
  );

  /// Joins an existing room as a player or read-only spectator.
  _ida.Future<_iy9x9st9.RoomJoinResult> joinRoom({
    required String roomCode,
    required String nickname,
    required bool asSpectator,
  }) => caller.callServerEndpoint<_iy9x9st9.RoomJoinResult>(
    'room',
    'joinRoom',
    {
      'roomCode': roomCode,
      'nickname': nickname,
      'asSpectator': asSpectator,
    },
  );

  /// Fetches basic room details for a verified member.
  _ida.Future<_iogdompn.Room> getRoom({
    required int roomId,
    required String sessionToken,
  }) => caller.callServerEndpoint<_iogdompn.Room>(
    'room',
    'getRoom',
    {
      'roomId': roomId,
      'sessionToken': sessionToken,
    },
  );

  /// Fetches the latest room snapshot (used on initial load and late joining).
  _ida.Future<_ialpfd84.RoomSnapshot> getRoomSnapshot({
    required int roomId,
    required String sessionToken,
  }) => caller.callServerEndpoint<_ialpfd84.RoomSnapshot>(
    'room',
    'getRoomSnapshot',
    {
      'roomId': roomId,
      'sessionToken': sessionToken,
    },
  );

  /// Transitions the room from waiting to live (host only).
  _ida.Future<_ialpfd84.RoomSnapshot> startRoom({
    required int roomId,
    required String sessionToken,
  }) => caller.callServerEndpoint<_ialpfd84.RoomSnapshot>(
    'room',
    'startRoom',
    {
      'roomId': roomId,
      'sessionToken': sessionToken,
    },
  );

  /// Switches the room's active experience (host only).
  _ida.Future<_ialpfd84.RoomSnapshot> setCurrentActivity({
    required int roomId,
    required String sessionToken,
    required _ib8jp7ez.ActivityType activity,
  }) => caller.callServerEndpoint<_ialpfd84.RoomSnapshot>(
    'room',
    'setCurrentActivity',
    {
      'roomId': roomId,
      'sessionToken': sessionToken,
      'activity': activity,
    },
  );

  /// Ends the room session for all participants (host only).
  _ida.Future<_ialpfd84.RoomSnapshot> endRoom({
    required int roomId,
    required String sessionToken,
  }) => caller.callServerEndpoint<_ialpfd84.RoomSnapshot>(
    'room',
    'endRoom',
    {
      'roomId': roomId,
      'sessionToken': sessionToken,
    },
  );

  /// Real-time Serverpod stream emitting an immediate snapshot then live events.
  _ida.Stream<_ipw9pbw1.RoomEvent> watchRoom({
    required int roomId,
    required String sessionToken,
  }) =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_ipw9pbw1.RoomEvent>,
        _ipw9pbw1.RoomEvent
      >(
        'room',
        'watchRoom',
        {
          'roomId': roomId,
          'sessionToken': sessionToken,
        },
        {},
      );
}

/// Server-authoritative Pass-the-Spark endpoint with atomic transfer locking.
/// {@category Endpoint}
class EndpointSpark extends _isc.EndpointRef {
  EndpointSpark(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'spark';

  /// Starts a new Pass-the-Spark session (host only).
  _ida.Future<_iew08biy.SparkSnapshot> startSparkSession({
    required int roomId,
    required String sessionToken,
    int? initialOwnerId,
  }) => caller.callServerEndpoint<_iew08biy.SparkSnapshot>(
    'spark',
    'startSparkSession',
    {
      'roomId': roomId,
      'sessionToken': sessionToken,
      'initialOwnerId': initialOwnerId,
    },
  );

  /// Gets the latest Pass-the-Spark snapshot for late joiners.
  _ida.Future<_iew08biy.SparkSnapshot> getSparkSnapshot({
    required int roomId,
    required String sessionToken,
  }) => caller.callServerEndpoint<_iew08biy.SparkSnapshot>(
    'spark',
    'getSparkSnapshot',
    {
      'roomId': roomId,
      'sessionToken': sessionToken,
    },
  );

  /// Requests transferring the spark to another active participant.
  _ida.Future<_iew08biy.SparkSnapshot> requestSparkTransfer({
    required int roomId,
    required String sessionToken,
    required int toParticipantId,
    required String edgeDirection,
  }) => caller.callServerEndpoint<_iew08biy.SparkSnapshot>(
    'spark',
    'requestSparkTransfer',
    {
      'roomId': roomId,
      'sessionToken': sessionToken,
      'toParticipantId': toParticipantId,
      'edgeDirection': edgeDirection,
    },
  );

  /// Accepts a pending spark transfer targeted at the caller.
  _ida.Future<_iew08biy.SparkSnapshot> acceptSparkTransfer({
    required int roomId,
    required String sessionToken,
    required int transferId,
  }) => caller.callServerEndpoint<_iew08biy.SparkSnapshot>(
    'spark',
    'acceptSparkTransfer',
    {
      'roomId': roomId,
      'sessionToken': sessionToken,
      'transferId': transferId,
    },
  );

  /// Rejects (or cancels) a pending spark transfer.
  _ida.Future<_iew08biy.SparkSnapshot> rejectSparkTransfer({
    required int roomId,
    required String sessionToken,
    required int transferId,
  }) => caller.callServerEndpoint<_iew08biy.SparkSnapshot>(
    'spark',
    'rejectSparkTransfer',
    {
      'roomId': roomId,
      'sessionToken': sessionToken,
      'transferId': transferId,
    },
  );

  /// Returns transfer history for the active spark session.
  _ida.Future<List<_i5sr2xjk.SparkTransfer>> getSparkHistory({
    required int roomId,
    required String sessionToken,
  }) => caller.callServerEndpoint<List<_i5sr2xjk.SparkTransfer>>(
    'spark',
    'getSparkHistory',
    {
      'roomId': roomId,
      'sessionToken': sessionToken,
    },
  );

  /// Ends the Pass-the-Spark session (host only).
  _ida.Future<_iew08biy.SparkSnapshot> endSparkSession({
    required int roomId,
    required String sessionToken,
  }) => caller.callServerEndpoint<_iew08biy.SparkSnapshot>(
    'spark',
    'endSparkSession',
    {
      'roomId': roomId,
      'sessionToken': sessionToken,
    },
  );

  /// Real-time Pass-the-Spark stream with immediate snapshot.
  _ida.Stream<_i06erfez.SparkEvent> watchSpark({
    required int roomId,
    required String sessionToken,
  }) =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_i06erfez.SparkEvent>,
        _i06erfez.SparkEvent
      >(
        'spark',
        'watchSpark',
        {
          'roomId': roomId,
          'sessionToken': sessionToken,
        },
        {},
      );
}

/// Server-authoritative Live Tug-of-War endpoint with rate-limited physics.
/// {@category Endpoint}
class EndpointTug extends _isc.EndpointRef {
  EndpointTug(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'tug';

  /// Starts a new Tug-of-War match (host only).
  _ida.Future<_i6bm2tl5.TugSnapshot> startTugSession({
    required int roomId,
    required String sessionToken,
  }) => caller.callServerEndpoint<_i6bm2tl5.TugSnapshot>(
    'tug',
    'startTugSession',
    {
      'roomId': roomId,
      'sessionToken': sessionToken,
    },
  );

  _ida.Future<_i6bm2tl5.TugSnapshot> getTugSnapshot({
    required int roomId,
    required String sessionToken,
  }) => caller.callServerEndpoint<_i6bm2tl5.TugSnapshot>(
    'tug',
    'getTugSnapshot',
    {
      'roomId': roomId,
      'sessionToken': sessionToken,
    },
  );

  /// Joins Team A (left) or Team B (right).
  _ida.Future<_i6bm2tl5.TugSnapshot> joinTugTeam({
    required int roomId,
    required String sessionToken,
    required String team,
  }) => caller.callServerEndpoint<_i6bm2tl5.TugSnapshot>(
    'tug',
    'joinTugTeam',
    {
      'roomId': roomId,
      'sessionToken': sessionToken,
      'team': team,
    },
  );

  /// Processes one rate-limited pull input and updates rope physics on the server.
  _ida.Future<_i6bm2tl5.TugSnapshot> submitTugInput({
    required int roomId,
    required String sessionToken,
  }) => caller.callServerEndpoint<_i6bm2tl5.TugSnapshot>(
    'tug',
    'submitTugInput',
    {
      'roomId': roomId,
      'sessionToken': sessionToken,
    },
  );

  _ida.Future<List<_irfhopf8.TugTeamMember>> getTugLeaderboard({
    required int roomId,
    required String sessionToken,
  }) => caller.callServerEndpoint<List<_irfhopf8.TugTeamMember>>(
    'tug',
    'getTugLeaderboard',
    {
      'roomId': roomId,
      'sessionToken': sessionToken,
    },
  );

  _ida.Future<_i6bm2tl5.TugSnapshot> pauseTugSession({
    required int roomId,
    required String sessionToken,
  }) => caller.callServerEndpoint<_i6bm2tl5.TugSnapshot>(
    'tug',
    'pauseTugSession',
    {
      'roomId': roomId,
      'sessionToken': sessionToken,
    },
  );

  _ida.Future<_i6bm2tl5.TugSnapshot> resumeTugSession({
    required int roomId,
    required String sessionToken,
  }) => caller.callServerEndpoint<_i6bm2tl5.TugSnapshot>(
    'tug',
    'resumeTugSession',
    {
      'roomId': roomId,
      'sessionToken': sessionToken,
    },
  );

  _ida.Future<_i6bm2tl5.TugSnapshot> resetTugSession({
    required int roomId,
    required String sessionToken,
  }) => caller.callServerEndpoint<_i6bm2tl5.TugSnapshot>(
    'tug',
    'resetTugSession',
    {
      'roomId': roomId,
      'sessionToken': sessionToken,
    },
  );

  _ida.Future<_i6bm2tl5.TugSnapshot> endTugSession({
    required int roomId,
    required String sessionToken,
  }) => caller.callServerEndpoint<_i6bm2tl5.TugSnapshot>(
    'tug',
    'endTugSession',
    {
      'roomId': roomId,
      'sessionToken': sessionToken,
    },
  );

  /// Real-time Tug-of-War stream emitting current state then live updates.
  _ida.Stream<_iptvy4rb.TugEvent> watchTug({
    required int roomId,
    required String sessionToken,
  }) =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_iptvy4rb.TugEvent>,
        _iptvy4rb.TugEvent
      >(
        'tug',
        'watchTug',
        {
          'roomId': roomId,
          'sessionToken': sessionToken,
        },
        {},
      );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_i6jyebho.Greeting> hello(String name) =>
      caller.callServerEndpoint<_i6jyebho.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

class Modules {
  Modules(Client client) : _client = client;

  final Client _client;

  late final _iaic.Caller serverpod_auth_idp = _iaic.Caller(_client);

  late final _iacc.Caller serverpod_auth_core = _iacc.Caller(_client);
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointEmailIdp emailIdp = EndpointEmailIdp(this);

  late final EndpointJwtRefresh jwtRefresh = EndpointJwtRefresh(this);

  late final EndpointCanvas canvas = EndpointCanvas(this);

  late final EndpointConcert concert = EndpointConcert(this);

  late final EndpointParticipant participant = EndpointParticipant(this);

  late final EndpointQuest quest = EndpointQuest(this);

  late final EndpointRoom room = EndpointRoom(this);

  late final EndpointSpark spark = EndpointSpark(this);

  late final EndpointTug tug = EndpointTug(this);

  late final EndpointGreeting greeting = EndpointGreeting(this);

  late final Modules modules = Modules(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'canvas': canvas,
    'concert': concert,
    'participant': participant,
    'quest': quest,
    'room': room,
    'spark': spark,
    'tug': tug,
    'greeting': greeting,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
