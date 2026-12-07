import SwiftUI

struct DashboardView: View {
    private let records = SampleSleepData.records
    private var lastNight: SleepSession { records[0] }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Good morning")
                            .font(.title2.weight(.semibold))
                        Text("Here's how you slept last night.")
                            .foregroundStyle(.secondary)
                    }

                    lastNightCard

                    VStack(alignment: .leading, spacing: 12) {
                        Text("Recent nights")
                            .font(.headline)

                        ForEach(records.prefix(3)) { record in
                            SleepSessionRow(session: record)
                        }

                        NavigationLink {
                            SleepHistoryView(records: records)
                        } label: {
                            HStack {
                                Text("View sleep history")
                                Spacer()
                                Image(systemName: "arrow.right")
                            }
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(.indigo)
                            .padding(.top, 4)
                        }
                    }
                }
                .padding()
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Sleep Tracker")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Image(systemName: "moon.stars.fill")
                        .foregroundStyle(.indigo)
                        .accessibilityLabel("Sleep Tracker")
                }
            }
        }
    }

    private var lastNightCard: some View {
        VStack(alignment: .leading, spacing: 18) {
            HStack {
                Label("LAST NIGHT", systemImage: "moon.fill")
                    .font(.caption.weight(.bold))
                    .foregroundStyle(.secondary)
                Spacer()
                Label("\(lastNight.score)", systemImage: "sparkles")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.indigo)
                    .accessibilityLabel("Sleep score \(lastNight.score)")
            }

            VStack(alignment: .leading, spacing: 4) {
                Text(lastNight.formattedDuration)
                    .font(.system(size: 38, weight: .bold, design: .rounded))
                Text("Time asleep")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            ProgressView(value: lastNight.durationHours, total: 8)
                .tint(.indigo)
                .accessibilityLabel("Sleep duration toward an 8 hour goal")

            HStack {
                sleepTime(label: "Bedtime", time: lastNight.bedtime, icon: "moon")
                Spacer()
                sleepTime(label: "Wake up", time: lastNight.wakeTime, icon: "sun.max")
            }
        }
        .padding(20)
        .background(.background, in: RoundedRectangle(cornerRadius: 22))
    }

    private func sleepTime(label: String, time: String, icon: String) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Label(label, systemImage: icon)
                .font(.caption)
                .foregroundStyle(.secondary)
            Text(time)
                .font(.subheadline.weight(.semibold))
        }
    }
}

struct SleepHistoryView: View {
    let records: [SleepSession]

    var body: some View {
        List {
            Section("Recent sleep") {
                ForEach(records) { record in
                    SleepSessionRow(session: record)
                }
            }
        }
        .listStyle(.insetGrouped)
        .navigationTitle("Sleep history")
        .navigationBarTitleDisplayMode(.inline)
    }
}

private struct SleepSessionRow: View {
    let session: SleepSession

    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: "moon.zzz.fill")
                .font(.title3)
                .foregroundStyle(.indigo)
                .frame(width: 42, height: 42)
                .background(.indigo.opacity(0.1), in: RoundedRectangle(cornerRadius: 12))

            VStack(alignment: .leading, spacing: 4) {
                Text(session.wakeDate, format: .dateTime.weekday(.wide).month(.abbreviated).day())
                    .font(.subheadline.weight(.semibold))
                Text("\(session.bedtime) – \(session.wakeTime)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            VStack(alignment: .trailing, spacing: 4) {
                Text(session.formattedDuration)
                    .font(.subheadline.weight(.semibold))
                Text("Score \(session.score)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.vertical, 4)
    }
}
