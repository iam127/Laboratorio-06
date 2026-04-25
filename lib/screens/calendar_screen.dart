import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import '../utils/app_colors.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  DateTime _selectedDay = DateTime.now();
  DateTime _focusedDay = DateTime.now();
  final Map<DateTime, List<CalendarEvent>> _events = {};

  List<CalendarEvent> _getEventsForDay(DateTime day) {
    return _events[DateTime.utc(day.year, day.month, day.day)] ?? [];
  }

  List<CalendarEvent> get _allEvents =>
      _events.values.expand((e) => e).toList()
        ..sort((a, b) => a.date.compareTo(b.date));

  String _formatDate(DateTime date) {
    const months = [
      'enero', 'febrero', 'marzo', 'abril', 'mayo', 'junio',
      'julio', 'agosto', 'septiembre', 'octubre', 'noviembre', 'diciembre',
    ];
    const days = [
      'Lunes', 'Martes', 'Miércoles', 'Jueves',
      'Viernes', 'Sábado', 'Domingo',
    ];
    return '${days[date.weekday - 1]}, ${date.day} de ${months[date.month - 1]} ${date.year}';
  }

  String _formatDateShort(DateTime date) {
    const months = [
      'ene', 'feb', 'mar', 'abr', 'may', 'jun',
      'jul', 'ago', 'sep', 'oct', 'nov', 'dic',
    ];
    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }

  // ══════════════════════════════════════════════════════
  // BUSCADOR
  // ══════════════════════════════════════════════════════
  void _showSearchSheet() {
    final searchController = TextEditingController();
    List<CalendarEvent> results = [];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            void onSearch(String query) {
              setSheetState(() {
                results = _allEvents
                    .where((e) =>
                        e.title.toLowerCase().contains(query.toLowerCase()))
                    .toList();
              });
            }

            return Container(
              height: MediaQuery.of(context).size.height * 0.85,
              decoration: const BoxDecoration(
                color: AppColors.surface,
                borderRadius:
                    BorderRadius.vertical(top: Radius.circular(24)),
                border: Border(top: BorderSide(color: AppColors.border)),
              ),
              child: Column(
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 12),
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppColors.border,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      children: [
                        Icon(Icons.search,
                            color: AppColors.accent, size: 22),
                        SizedBox(width: 10),
                        Text(
                          'Buscar eventos',
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: TextField(
                      controller: searchController,
                      autofocus: true,
                      onChanged: onSearch,
                      style:
                          const TextStyle(color: AppColors.textPrimary),
                      decoration: InputDecoration(
                        hintText: 'Escribe el nombre del evento...',
                        hintStyle: const TextStyle(
                            color: AppColors.textSecondary),
                        prefixIcon: const Icon(Icons.search,
                            color: AppColors.accent, size: 20),
                        filled: true,
                        fillColor: AppColors.card,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide:
                              const BorderSide(color: AppColors.border),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide:
                              const BorderSide(color: AppColors.border),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(
                              color: AppColors.accent, width: 1.5),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: searchController.text.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.manage_search,
                                    color: AppColors.border, size: 48),
                                const SizedBox(height: 12),
                                const Text('Escribe para buscar',
                                    style: TextStyle(
                                        color: AppColors.textSecondary,
                                        fontSize: 14)),
                              ],
                            ),
                          )
                        : results.isEmpty
                            ? Center(
                                child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.search_off,
                                        color: AppColors.border,
                                        size: 48),
                                    const SizedBox(height: 12),
                                    const Text(
                                        'No se encontraron eventos',
                                        style: TextStyle(
                                            color:
                                                AppColors.textSecondary,
                                            fontSize: 14)),
                                  ],
                                ),
                              )
                            : ListView.builder(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 20),
                                itemCount: results.length,
                                itemBuilder: (context, index) {
                                  final event = results[index];
                                  return GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        _selectedDay = event.date;
                                        _focusedDay = event.date;
                                      });
                                      Navigator.pop(context);
                                    },
                                    child: Container(
                                      margin: const EdgeInsets.only(
                                          bottom: 10),
                                      padding: const EdgeInsets.all(14),
                                      decoration: BoxDecoration(
                                        color: AppColors.card,
                                        borderRadius:
                                            BorderRadius.circular(14),
                                        border: Border.all(
                                            color: AppColors.border),
                                      ),
                                      child: Row(
                                        children: [
                                          Container(
                                            width: 4,
                                            height: 44,
                                            decoration: BoxDecoration(
                                              color: event.color,
                                              borderRadius:
                                                  BorderRadius.circular(
                                                      2),
                                            ),
                                          ),
                                          const SizedBox(width: 12),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment
                                                      .start,
                                              children: [
                                                Text(event.title,
                                                    style: const TextStyle(
                                                        color: AppColors
                                                            .textPrimary,
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight
                                                                .w600)),
                                                const SizedBox(height: 4),
                                                Row(
                                                  children: [
                                                    const Icon(
                                                        Icons
                                                            .calendar_today,
                                                        size: 11,
                                                        color: AppColors
                                                            .textSecondary),
                                                    const SizedBox(
                                                        width: 4),
                                                    Text(
                                                        _formatDateShort(
                                                            event.date),
                                                        style: const TextStyle(
                                                            color: AppColors
                                                                .textSecondary,
                                                            fontSize: 11)),
                                                    const SizedBox(
                                                        width: 10),
                                                    const Icon(
                                                        Icons.access_time,
                                                        size: 11,
                                                        color: AppColors
                                                            .textSecondary),
                                                    const SizedBox(
                                                        width: 4),
                                                    Text(event.time,
                                                        style: const TextStyle(
                                                            color: AppColors
                                                                .textSecondary,
                                                            fontSize: 11)),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                          const Icon(
                                              Icons.arrow_forward_ios,
                                              size: 12,
                                              color:
                                                  AppColors.textSecondary),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  // ══════════════════════════════════════════════════════
  // NOTIFICACIONES
  // ══════════════════════════════════════════════════════
  void _showNotificationsSheet() {
    final now = DateTime.now();
    final proximos = _allEvents
        .where((e) => e.date.isAfter(now) || isSameDay(e.date, now))
        .toList();
    final pasados = _allEvents
        .where((e) => e.date.isBefore(now) && !isSameDay(e.date, now))
        .toList();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.85,
          decoration: const BoxDecoration(
            color: AppColors.surface,
            borderRadius:
                BorderRadius.vertical(top: Radius.circular(24)),
            border: Border(top: BorderSide(color: AppColors.border)),
          ),
          child: Column(
            children: [
              Container(
                margin: const EdgeInsets.only(top: 12),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.border,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    const Icon(Icons.notifications,
                        color: AppColors.accent, size: 22),
                    const SizedBox(width: 10),
                    const Text(
                      'Notificaciones',
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.accentSoft,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                            color: AppColors.accent.withOpacity(0.4)),
                      ),
                      child: Text(
                        '${proximos.length} próximos',
                        style: const TextStyle(
                          color: AppColors.accent,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: _allEvents.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.notifications_none,
                                color: AppColors.border, size: 48),
                            const SizedBox(height: 12),
                            const Text('No hay eventos creados',
                                style: TextStyle(
                                    color: AppColors.textSecondary,
                                    fontSize: 14)),
                          ],
                        ),
                      )
                    : ListView(
                        padding:
                            const EdgeInsets.symmetric(horizontal: 20),
                        children: [
                          if (proximos.isNotEmpty)
                            _buildNotifSection(
                                'Próximos eventos', proximos, true),
                          if (pasados.isNotEmpty) ...[
                            const SizedBox(height: 16),
                            _buildNotifSection(
                                'Eventos pasados', pasados, false),
                          ],
                        ],
                      ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildNotifSection(
      String title, List<CalendarEvent> events, bool isUpcoming) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: isUpcoming
                    ? AppColors.accent
                    : AppColors.textSecondary,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              title,
              style: TextStyle(
                color: isUpcoming
                    ? AppColors.accent
                    : AppColors.textSecondary,
                fontSize: 13,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        ...events.map((event) => GestureDetector(
              onTap: () {
                setState(() {
                  _selectedDay = event.date;
                  _focusedDay = event.date;
                });
                Navigator.pop(context);
              },
              child: Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: isUpcoming ? AppColors.card : AppColors.bg,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: isUpcoming
                        ? event.color.withOpacity(0.3)
                        : AppColors.border,
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: event.color
                            .withOpacity(isUpcoming ? 0.15 : 0.05),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        isUpcoming
                            ? Icons.event
                            : Icons.event_available,
                        color: event.color
                            .withOpacity(isUpcoming ? 1 : 0.4),
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            event.title,
                            style: TextStyle(
                              color: isUpcoming
                                  ? AppColors.textPrimary
                                  : AppColors.textSecondary,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            '${_formatDateShort(event.date)} · ${event.time}',
                            style: TextStyle(
                              color: isUpcoming
                                  ? AppColors.textSecondary
                                  : AppColors.border,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.arrow_forward_ios,
                        size: 12, color: AppColors.textSecondary),
                  ],
                ),
              ),
            )),
      ],
    );
  }

  // ══════════════════════════════════════════════════════
  // DIALOG AGREGAR EVENTO
  // ══════════════════════════════════════════════════════
  void _showAddEventDialog() {
    final titleController = TextEditingController();
    final timeController = TextEditingController();
    Color selectedColor = AppColors.accent;

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return Dialog(
              backgroundColor: AppColors.card,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: const BorderSide(color: AppColors.border),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 4,
                          height: 24,
                          decoration: BoxDecoration(
                            color: AppColors.accent,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Text(
                          'Nuevo Evento',
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      _formatDate(_selectedDay),
                      style: const TextStyle(
                          color: AppColors.textSecondary, fontSize: 12),
                    ),
                    const SizedBox(height: 22),
                    _buildDialogField(
                      controller: titleController,
                      label: 'Título del evento',
                      icon: Icons.title,
                    ),
                    const SizedBox(height: 14),
                    _buildDialogField(
                      controller: timeController,
                      label: 'Hora (ej: 09:00 - 10:00)',
                      icon: Icons.access_time,
                    ),
                    const SizedBox(height: 20),
                    const Text('Color',
                        style: TextStyle(
                            color: AppColors.textSecondary, fontSize: 13)),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        AppColors.accent,
                        AppColors.warning,
                        AppColors.danger,
                        const Color(0xFF79C0FF),
                      ].map((color) {
                        final isSelected = selectedColor == color;
                        return GestureDetector(
                          onTap: () => setDialogState(
                              () => selectedColor = color),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            margin: const EdgeInsets.only(right: 10),
                            width: isSelected ? 34 : 28,
                            height: isSelected ? 34 : 28,
                            decoration: BoxDecoration(
                              color: color,
                              shape: BoxShape.circle,
                              border: isSelected
                                  ? Border.all(
                                      color: Colors.white, width: 2)
                                  : null,
                            ),
                            child: isSelected
                                ? const Icon(Icons.check,
                                    color: Colors.white, size: 16)
                                : null,
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 26),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () => Navigator.pop(context),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AppColors.textSecondary,
                              side: const BorderSide(
                                  color: AppColors.border),
                              padding: const EdgeInsets.symmetric(
                                  vertical: 14),
                              shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.circular(12)),
                            ),
                            child: const Text('Cancelar'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              if (titleController.text.isNotEmpty) {
                                final key = DateTime.utc(
                                  _selectedDay.year,
                                  _selectedDay.month,
                                  _selectedDay.day,
                                );
                                setState(() {
                                  _events[key] = [
                                    ...(_events[key] ?? []),
                                    CalendarEvent(
                                      title: titleController.text,
                                      time: timeController.text.isEmpty
                                          ? 'Sin hora'
                                          : timeController.text,
                                      color: selectedColor,
                                      date: key,
                                    ),
                                  ];
                                });
                                Navigator.pop(context);
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.accent,
                              foregroundColor: AppColors.bg,
                              padding: const EdgeInsets.symmetric(
                                  vertical: 14),
                              shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.circular(12)),
                            ),
                            child: const Text('Guardar',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold)),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildDialogField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
  }) {
    return TextField(
      controller: controller,
      style: const TextStyle(color: AppColors.textPrimary),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: AppColors.textSecondary),
        prefixIcon: Icon(icon, color: AppColors.accent, size: 20),
        filled: true,
        fillColor: AppColors.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide:
              const BorderSide(color: AppColors.accent, width: 1.5),
        ),
      ),
    );
  }

  // ══════════════════════════════════════════════════════
  // BUILD
  // ══════════════════════════════════════════════════════
  @override
  Widget build(BuildContext context) {
    final events = _getEventsForDay(_selectedDay);
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildStatsBar(events.length),
            _buildCalendar(),
            _buildDayHeader(events.length),
            Expanded(child: _buildEventList(events)),
          ],
        ),
      ),
      floatingActionButton: _buildFAB(),
    );
  }

  Widget _buildHeader() {
    final proximos = _allEvents
        .where((e) =>
            e.date.isAfter(DateTime.now()) ||
            isSameDay(e.date, DateTime.now()))
        .length;

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
      decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: AppColors.border))),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.accentSoft,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.calendar_month,
                color: AppColors.accent, size: 20),
          ),
          const SizedBox(width: 12),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Mi Calendario',
                  style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      letterSpacing: -0.3)),
              Text('Gestión de eventos',
                  style: TextStyle(
                      color: AppColors.textSecondary, fontSize: 11)),
            ],
          ),
          const Spacer(),
          Stack(
            children: [
              IconButton(
                onPressed: _showNotificationsSheet,
                icon: const Icon(Icons.notifications_none,
                    color: AppColors.textSecondary),
              ),
              if (proximos > 0)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    width: 16,
                    height: 16,
                    decoration: const BoxDecoration(
                        color: AppColors.danger, shape: BoxShape.circle),
                    child: Center(
                      child: Text('$proximos',
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 9,
                              fontWeight: FontWeight.bold)),
                    ),
                  ),
                ),
            ],
          ),
          IconButton(
            onPressed: _showSearchSheet,
            icon: const Icon(Icons.search,
                color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsBar(int eventCount) {
    final totalEventos =
        _events.values.fold(0, (sum, list) => sum + list.length);
    final diasConEventos = _events.keys.length;
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.accentSoft,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.accent.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStat('$totalEventos', 'Total eventos'),
          Container(width: 1, height: 30, color: AppColors.border),
          _buildStat('$diasConEventos', 'Días con eventos'),
          Container(width: 1, height: 30, color: AppColors.border),
          _buildStat('$eventCount', 'Este día'),
        ],
      ),
    );
  }

  Widget _buildStat(String value, String label) {
    return Column(
      children: [
        Text(value,
            style: const TextStyle(
                color: AppColors.accent,
                fontSize: 20,
                fontWeight: FontWeight.bold)),
        Text(label,
            style: const TextStyle(
                color: AppColors.textSecondary, fontSize: 10)),
      ],
    );
  }

  Widget _buildCalendar() {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: TableCalendar<CalendarEvent>(
        firstDay: DateTime.utc(2025, 1, 1),
        lastDay: DateTime.utc(2027, 12, 31),
        focusedDay: _focusedDay,
        selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
        eventLoader: _getEventsForDay,
        calendarFormat: CalendarFormat.month,
        startingDayOfWeek: StartingDayOfWeek.monday,
        onDaySelected: (selectedDay, focusedDay) {
          setState(() {
            _selectedDay = selectedDay;
            _focusedDay = focusedDay;
          });
        },
        calendarStyle: const CalendarStyle(
          defaultTextStyle:
              TextStyle(color: AppColors.textPrimary, fontSize: 13),
          weekendTextStyle:
              TextStyle(color: AppColors.textSecondary, fontSize: 13),
          outsideDaysVisible: false,
          selectedDecoration: BoxDecoration(
              color: AppColors.accent, shape: BoxShape.circle),
          selectedTextStyle: TextStyle(
              color: AppColors.bg,
              fontWeight: FontWeight.bold,
              fontSize: 13),
          todayDecoration: BoxDecoration(
              color: AppColors.accentSoft, shape: BoxShape.circle),
          todayTextStyle: TextStyle(
              color: AppColors.accent,
              fontWeight: FontWeight.bold,
              fontSize: 13),
          markerDecoration: BoxDecoration(
              color: AppColors.accent, shape: BoxShape.circle),
          markerSize: 5,
          markersMaxCount: 3,
          cellMargin: EdgeInsets.all(4),
        ),
        headerStyle: const HeaderStyle(
          formatButtonVisible: false,
          titleCentered: true,
          titleTextStyle: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 15,
              fontWeight: FontWeight.bold),
          leftChevronIcon:
              Icon(Icons.chevron_left, color: AppColors.textSecondary),
          rightChevronIcon:
              Icon(Icons.chevron_right, color: AppColors.textSecondary),
          headerPadding:
              EdgeInsets.symmetric(vertical: 10, horizontal: 8),
        ),
        daysOfWeekStyle: const DaysOfWeekStyle(
          weekdayStyle: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 11,
              fontWeight: FontWeight.w600),
          weekendStyle: TextStyle(
              color: AppColors.border,
              fontSize: 11,
              fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  Widget _buildDayHeader(int count) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(_formatDate(_selectedDay),
                    style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 14,
                        fontWeight: FontWeight.bold)),
                Text(
                  count == 0
                      ? 'Sin eventos'
                      : '$count evento${count > 1 ? 's' : ''}',
                  style: const TextStyle(
                      color: AppColors.textSecondary, fontSize: 12),
                ),
              ],
            ),
          ),
          if (count > 0)
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.accentSoft,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                    color: AppColors.accent.withOpacity(0.4)),
              ),
              child: Text('$count',
                  style: const TextStyle(
                      color: AppColors.accent,
                      fontSize: 12,
                      fontWeight: FontWeight.bold)),
            ),
        ],
      ),
    );
  }

  Widget _buildEventList(List<CalendarEvent> events) {
    if (events.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                  color: AppColors.surface,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.border)),
              child: const Icon(Icons.event_available,
                  color: AppColors.textSecondary, size: 28),
            ),
            const SizedBox(height: 12),
            const Text('Sin eventos para este día',
                style: TextStyle(
                    color: AppColors.textSecondary, fontSize: 14)),
            const SizedBox(height: 4),
            const Text('Presiona + para agregar uno',
                style:
                    TextStyle(color: AppColors.border, fontSize: 12)),
          ],
        ),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
      itemCount: events.length,
      itemBuilder: (context, index) =>
          EventCard(event: events[index], index: index),
    );
  }

  Widget _buildFAB() {
    return FloatingActionButton.extended(
      onPressed: _showAddEventDialog,
      backgroundColor: AppColors.accent,
      foregroundColor: AppColors.bg,
      icon: const Icon(Icons.add),
      label: const Text('Agregar',
          style: TextStyle(fontWeight: FontWeight.bold)),
    );
  }
}

// ══════════════════════════════════════════════════════════
// WIDGET: EventCard
// ══════════════════════════════════════════════════════════
class EventCard extends StatelessWidget {
  final CalendarEvent event;
  final int index;

  const EventCard({super.key, required this.event, required this.index});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 70,
            decoration: BoxDecoration(
              color: event.color,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(14),
                bottomLeft: Radius.circular(14),
              ),
            ),
          ),
          const SizedBox(width: 14),
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: event.color.withOpacity(0.15),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text('${index + 1}',
                  style: TextStyle(
                      color: event.color,
                      fontSize: 13,
                      fontWeight: FontWeight.bold)),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(event.title,
                    style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 15,
                        fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.access_time,
                        size: 12, color: AppColors.textSecondary),
                    const SizedBox(width: 4),
                    Text(event.time,
                        style: const TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 12)),
                  ],
                ),
              ],
            ),
          ),
          Container(
            width: 8,
            height: 8,
            margin: const EdgeInsets.only(right: 16),
            decoration: BoxDecoration(
                color: event.color, shape: BoxShape.circle),
          ),
        ],
      ),
    );
  }
}