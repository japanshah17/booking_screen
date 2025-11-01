// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$BookingStore on _BookingStore, Store {
  late final _$selectedIndexAtom = Atom(
    name: '_BookingStore.selectedIndex',
    context: context,
  );

  @override
  int get selectedIndex {
    _$selectedIndexAtom.reportRead();
    return super.selectedIndex;
  }

  @override
  set selectedIndex(int value) {
    _$selectedIndexAtom.reportWrite(value, super.selectedIndex, () {
      super.selectedIndex = value;
    });
  }

  late final _$showPipAtom = Atom(
    name: '_BookingStore.showPip',
    context: context,
  );

  @override
  bool get showPip {
    _$showPipAtom.reportRead();
    return super.showPip;
  }

  @override
  set showPip(bool value) {
    _$showPipAtom.reportWrite(value, super.showPip, () {
      super.showPip = value;
    });
  }

  late final _$showBottomBarAtom = Atom(
    name: '_BookingStore.showBottomBar',
    context: context,
  );

  @override
  bool get showBottomBar {
    _$showBottomBarAtom.reportRead();
    return super.showBottomBar;
  }

  @override
  set showBottomBar(bool value) {
    _$showBottomBarAtom.reportWrite(value, super.showBottomBar, () {
      super.showBottomBar = value;
    });
  }

  late final _$totalSelectedAtom = Atom(
    name: '_BookingStore.totalSelected',
    context: context,
  );

  @override
  int get totalSelected {
    _$totalSelectedAtom.reportRead();
    return super.totalSelected;
  }

  @override
  set totalSelected(int value) {
    _$totalSelectedAtom.reportWrite(value, super.totalSelected, () {
      super.totalSelected = value;
    });
  }

  late final _$seatsAtom = Atom(name: '_BookingStore.seats', context: context);

  @override
  SeatDM get seats {
    _$seatsAtom.reportRead();
    return super.seats;
  }

  @override
  set seats(SeatDM value) {
    _$seatsAtom.reportWrite(value, super.seats, () {
      super.seats = value;
    });
  }

  late final _$selectIndexAsyncAction = AsyncAction(
    '_BookingStore.selectIndex',
    context: context,
  );

  @override
  Future<void> selectIndex(int index) {
    return _$selectIndexAsyncAction.run(() => super.selectIndex(index));
  }

  late final _$toggleShowPipAsyncAction = AsyncAction(
    '_BookingStore.toggleShowPip',
    context: context,
  );

  @override
  Future<void> toggleShowPip({required bool value}) {
    return _$toggleShowPipAsyncAction.run(
      () => super.toggleShowPip(value: value),
    );
  }

  late final _$_BookingStoreActionController = ActionController(
    name: '_BookingStore',
    context: context,
  );

  @override
  void togglePlatinumSeat(int index) {
    final _$actionInfo = _$_BookingStoreActionController.startAction(
      name: '_BookingStore.togglePlatinumSeat',
    );
    try {
      return super.togglePlatinumSeat(index);
    } finally {
      _$_BookingStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void toggleGoldSeat(int index) {
    final _$actionInfo = _$_BookingStoreActionController.startAction(
      name: '_BookingStore.toggleGoldSeat',
    );
    try {
      return super.toggleGoldSeat(index);
    } finally {
      _$_BookingStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void updateBottomBarVisibility() {
    final _$actionInfo = _$_BookingStoreActionController.startAction(
      name: '_BookingStore.updateBottomBarVisibility',
    );
    try {
      return super.updateBottomBarVisibility();
    } finally {
      _$_BookingStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
selectedIndex: ${selectedIndex},
showPip: ${showPip},
showBottomBar: ${showBottomBar},
totalSelected: ${totalSelected},
seats: ${seats}
    ''';
  }
}
