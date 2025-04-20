<<<<<<< HEAD
=======
// ignore_for_file: constant_identifier_names

>>>>>>> review
part of '../screen_layout.dart';
// import 'package:screen_layout/src/responsive_wrapper.dart';

/// Conditional values based on the active breakpoint.
///
/// Get a [value] that corresponds to active breakpoint
/// determined by [Condition]s set in [valueWhen].
/// Set a [defaultValue] for when no condition is
/// active. Requires a parent [context] that contains
/// a [ResponsiveWrapper].
///
/// No validation is performed on [Condition]s so
/// valid conditions must be passed.
class ResponsiveValue<T> {
  T? value;
  final T defaultValue;
  final List<Condition> valueWhen;

  final BuildContext context;

  ResponsiveValue(this.context,
      {required this.defaultValue, required this.valueWhen}) {
    // Breakpoint reference check. Verify a parent
    // [ResponsiveWrapper] exists if a reference is found.
    // if (valueWhen.firstWhereOrNull((element) => element.screenType != null) != null) {
    //   try {
    //     ResponsiveWrapper.of(context);
    //   } catch (e) {
    //     throw FlutterError.fromParts(<DiagnosticsNode>[
    //       ErrorSummary(
    //           'A ResponsiveCondition was caught referencing a nonexistant breakpoint.'),
    //       ErrorDescription(
    //           'A ResponsiveCondition requires a parent ResponsiveWrapper '
    //           'to reference breakpoints. Add a ResponsiveWrapper or remove breakpoint references.')
    //     ]);
    //   }
    // }

    List<Condition> conditions = valueWhen;
    // List<ResponsiveBreakpointSegment>? segments =
    //     ResponsiveWrapper.of(context).breakpointSegments;
    // conditions = conditions.map((e) {
    //   if (e.screenType == null) {
    //     return e.copyWith(
    //         breakpoint: Device.screenTypeMinWidths.keys
    //             .firstWhere(
    //                 (element) =>
    //                     element == e.screenType,
    //                 orElse: () =>
    //                     throw ('No Screentype `${e.screenType}` found.'))
    //             .responsiveBreakpoint
    //             .breakpoint
    //             .toInt());
    //   }
    //   return e;
    // }).toList();
    conditions.sort((a, b) => Device.screenTypeMinWidths[a.screenType]!
        .compareTo(Device.screenTypeMinWidths[b.screenType]!));
    // Get visible value from active condition.
    value = getValue(context, conditions) ?? defaultValue;
  }

  T? getValue(BuildContext context, List<Condition> conditions) {
    // Find the active condition.
    Condition? activeCondition = getActiveCondition(context, conditions);
    if (activeCondition == null) return null;
    // Return landscape value if orientation is landscape and landscape override value is provided.
    if (Device.orientation == Orientation.landscape &&
        activeCondition.landscapeValue != null) {
      return activeCondition.landscapeValue;
    }
    // Return active condition value or default value if null.
    return activeCondition.value;
  }

  /// Set [activeCondition].
  /// The active condition is found by matching the
  /// search criteria in order of precedence:
  /// 1. [Conditional.equals]
  /// Named breakpoints from a parent [ResponsiveWrapper].
  /// 2. [Conditional.smallerThan]
  ///   a. Named breakpoints.
  ///   b. Unnamed breakpoints.
  /// 3. [Conditional.largerThan]
  ///   a. Named breakpoints.
  ///   b. Unnamed breakpoints.
  /// Returns null if no Active Condition is found.
  Condition? getActiveCondition(
      BuildContext context, List<Condition> conditions) {
    Condition? equalsCondition = conditions.firstWhereOrNull((element) {
      if (element.condition == Conditional.equals) {
        return Device.screenType == element.screenType;
      }

      return false;
    });
    if (equalsCondition != null) {
      return equalsCondition;
    }

    Condition? smallerThanCondition = conditions.firstWhereOrNull((element) {
      if (element.condition == Conditional.smallerThan) {
        if (element.screenType != null) {
          return ScreenHelpers.isSmallerThan(element.screenType!);
        }

        return MediaQuery.of(context).size.width <
            Device.screenTypeMinWidths[element.screenType]!;
      }
      return false;
    });
    if (smallerThanCondition != null) {
      return smallerThanCondition;
    }

    Condition? largerThanCondition =
        conditions.reversed.firstWhereOrNull((element) {
      if (element.condition == Conditional.largerThan) {
        if (element.screenType != null) {
          return ScreenHelpers.isLargerThan(element.screenType!);
        }

        return MediaQuery.of(context).size.width >=
            Device.screenTypeMinWidths[element.screenType]!;
      }
      return false;
    });
    if (largerThanCondition != null) {
      return largerThanCondition;
    }

    return null;
  }
}

/// Internal equality comparators.
enum Conditional {
  largerThan,
  equals,
  smallerThan,
}

/// A conditional value provider.
///
/// Provides the [value] when the [condition] is active.
/// Compare conditions by setting either [breakpoint] or
/// [name] values.
class Condition<T> {
  final ScreenType? screenType;
  final Conditional? condition;
  final T? value;
  final T? landscapeValue;

  const Condition._(
      {this.screenType, this.condition, this.value, this.landscapeValue})
      : assert(screenType != null),
        assert((condition == Conditional.equals) ? screenType != null : true);

  const Condition.equals(
      {required ScreenType this.screenType, this.value, this.landscapeValue})
<<<<<<< HEAD
      : condition = Conditional.equals;

  const Condition.largerThan(
      {int? breakpoint, this.screenType, this.value, this.landscapeValue})
      : condition = Conditional.largerThan;

  const Condition.smallerThan(
      {int? breakpoint, this.screenType, this.value, this.landscapeValue})
      : condition = Conditional.smallerThan;
=======
      : condition = Conditional.EQUALS;

  const Condition.largerThan(
      {int? breakpoint, this.screenType, this.value, this.landscapeValue})
      : condition = Conditional.LARGER_THAN;

  const Condition.smallerThan(
      {int? breakpoint, this.screenType, this.value, this.landscapeValue})
      : condition = Conditional.SMALLER_THAN;
>>>>>>> review

  Condition copyWith({
    int? breakpoint,
    ScreenType? screenType,
    Conditional? condition,
    T? value,
    T? landscapeValue,
  }) =>
      Condition._(
        screenType: screenType ?? this.screenType,
        condition: condition ?? this.condition,
        value: value ?? this.value,
        landscapeValue: landscapeValue ?? this.value,
      );

  @override
  String toString() =>
      'Condition(, name: $screenType, condition: $condition, value: $value, landscapeValue: $landscapeValue)';

  int sort(Condition a, Condition b) {
    if (a.screenType == b.screenType) return 0;

    return (Device.screenTypeMinWidths[a.screenType]! <
            Device.screenTypeMinWidths[b.screenType]!)
        ? -1
        : 1;
  }
}

/// A convenience wrapper for responsive [Visibility].
///
/// ResponsiveVisibility accepts [Condition]s in
/// [visibleWhen] and [hiddenWhen] convenience
/// fields. The [child] widget is [visible] by default.
class ResponsiveVisibility extends StatelessWidget {
  final Widget child;
  final bool visible;
  final List<Condition> visibleWhen;
  final List<Condition> hiddenWhen;
  final Widget replacement;
  final bool maintainState;
  final bool maintainAnimation;
  final bool maintainSize;
  final bool maintainSemantics;
  final bool maintainInteractivity;

  const ResponsiveVisibility({
    super.key,
    required this.child,
    this.visible = true,
    this.visibleWhen = const [],
    this.hiddenWhen = const [],
    this.replacement = const SizedBox.shrink(),
    this.maintainState = false,
    this.maintainAnimation = false,
    this.maintainSize = false,
    this.maintainSemantics = false,
    this.maintainInteractivity = false,
  });

  @override
  Widget build(BuildContext context) {
    // Initialize mutable value holders.
    List<Condition> conditions = [];
    bool? visibleValue = visible;

    // Combine Conditions.
    conditions.addAll(visibleWhen.map((e) => e.copyWith(value: true)));
    conditions.addAll(hiddenWhen.map((e) => e.copyWith(value: false)));
    // Get visible value from active condition.
    visibleValue = ResponsiveValue(context,
            defaultValue: visibleValue, valueWhen: conditions)
        .value;

    return Visibility(
      replacement: replacement,
      visible: visibleValue!,
      maintainState: maintainState,
      maintainAnimation: maintainAnimation,
      maintainSize: maintainSize,
      maintainSemantics: maintainSemantics,
      maintainInteractivity: maintainInteractivity,
      child: child,
    );
  }
}

class ResponsiveConstraints extends StatelessWidget {
  final Widget child;
  final BoxConstraints? constraint;
  final List<Condition> constraintsWhen;

  const ResponsiveConstraints(
      {super.key,
      required this.child,
      this.constraint,
      this.constraintsWhen = const []});

  @override
  Widget build(BuildContext context) {
    // Initialize mutable value holders.
    BoxConstraints? constraintValue = constraint;
    // Get value from active condition.
    constraintValue = ResponsiveValue(context,
            defaultValue: constraintValue, valueWhen: constraintsWhen)
        .value;

    return Container(
      constraints: constraintValue,
      child: child,
    );
  }
}
