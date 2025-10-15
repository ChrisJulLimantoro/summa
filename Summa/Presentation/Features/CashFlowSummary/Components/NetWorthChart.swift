import SwiftUI
import Charts

// MARK: - Tooltip view
fileprivate struct ChartTooltip: View {
    let point: ChartPoint
    let currencyCode: String

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(point.date, style: .date)
                .font(.caption2)
                .foregroundColor(.secondary)
            Text("Income: \(point.income, format: .currency(code: currencyCode))")
                .font(.caption)
                .foregroundColor(.green)
            Text("Expense: \(point.expense, format: .currency(code: currencyCode))")
                .font(.caption)
                .foregroundColor(.red)
        }
        .padding(8)
        .background(.ultraThinMaterial)
        .cornerRadius(8)
        .shadow(radius: 2)
    }
}

// MARK: - Chart View
struct NetWorthChartView: View {
    @ObservedObject var viewModel: CashFlowViewModel

    // Interaction state
    @State private var selectedPoint: ChartPoint? = nil
    @State private var touchLocation: CGPoint = .zero
    @State private var showTooltip: Bool = false

    // currency code can be injected or read from settings
    var currencyCode = "USD"

    var body: some View {
        Chart {
            // Income line
            ForEach(viewModel.data) { pt in
                LineMark(
                    x: .value("Date", pt.date),
                    y: .value("Income", pt.income),
                    series: .value("Type", "Income")
                )
                .interpolationMethod(.catmullRom) // curved
                .foregroundStyle(.green)
                .lineStyle(StrokeStyle(lineWidth: 2))

                // Expense line
                LineMark(
                    x: .value("Date", pt.date),
                    y: .value("Expense", pt.expense),
                    series: .value("Type", "Expense")
                )
                .interpolationMethod(.catmullRom)
                .foregroundStyle(.red)
                .lineStyle(StrokeStyle(lineWidth: 2))
            }
        }
        .chartYAxis {
            AxisMarks(position: .leading)
        }
        .chartXAxis {
            AxisMarks(values: .automatic(desiredCount: 6)) { _ in
                AxisGridLine()
                AxisTick()
                AxisValueLabel(format: .dateTime.month().day())
            }
        }
        .frame(height: 280)
        .padding(.horizontal, 6)
        .chartOverlay { proxy in
            GeometryReader { geo in
                // Transparent layer to capture gestures over the chart plotting area
                Rectangle()
                    .fill(Color.clear)
                    .contentShape(Rectangle())
                    .gesture(
                        DragGesture(minimumDistance: 0)
                            .onChanged { value in
                                // Save location for tooltip placement
                                touchLocation = value.location
                                // Map x position to a chart value (Date)
                                if let date: Date = proxy.value(atX: value.location.x) {
                                    // find nearest point by date distance
                                    if let nearest = viewModel.data.min(by: { abs($0.date.timeIntervalSince(date)) < abs($1.date.timeIntervalSince(date)) }) {
                                        selectedPoint = nearest
                                        showTooltip = true
                                    } else {
                                        selectedPoint = nil
                                        showTooltip = false
                                    }
                                } else {
                                    selectedPoint = nil
                                    showTooltip = false
                                }
                            }
                            .onEnded { _ in
                                // Optionally hide tooltip after a short delay
                                DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                                    withAnimation(.easeOut) {
                                        showTooltip = false
                                    }
                                }
                            }
                    )
            }
        }
        // Tooltip overlay: position relative to chart area using captured touchLocation
        .overlay(alignment: .topLeading) {
            if let point = selectedPoint, showTooltip {
                ChartTooltip(point: point, currencyCode: currencyCode)
                    // position() places the tooltip inside the overlay coordinate system
                    .position(x: boundedX(touchLocation.x), y: boundedY(touchLocation.y))
                    .transition(.opacity.combined(with: .scale))
            }
        }
        // Smooth animation when the underlying data array changes.
        // ChartPoint is Equatable so this compiles.
        .animation(.easeInOut, value: viewModel.data)
    }

    // Keep tooltip inside view bounds (simple clamps)
    private func boundedX(_ x: CGFloat) -> CGFloat {
        max(8, min(x, UIScreen.main.bounds.width - 100))
    }
    private func boundedY(_ y: CGFloat) -> CGFloat {
        max(28, y - 40) // show above finger
    }
}

#Preview {
    let vm = CashFlowViewModel()
    vm.data = [
        ChartPoint(date: Date().addingTimeInterval(-86400*6), income: 120, expense: 30),
        ChartPoint(date: Date().addingTimeInterval(-86400*5), income: 150, expense: 80),
        ChartPoint(date: Date().addingTimeInterval(-86400*4), income: 90, expense: 30),
        ChartPoint(date: Date().addingTimeInterval(-86400*3), income: 200, expense: 120),
        ChartPoint(date: Date().addingTimeInterval(-86400*2), income: 180, expense: 50),
        ChartPoint(date: Date().addingTimeInterval(-86400*1), income: 240, expense: 120),
        ChartPoint(date: Date(), income: 210, expense: 60)
    ]
    return NetWorthChartView(viewModel: vm)
        .padding()
}
