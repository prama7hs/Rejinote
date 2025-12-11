//
//  HomeView.swift
//  Rejinote
//
//  Created by Pramath S on 06/11/25.
//

import SwiftUI

struct HomeView: View {
    @State private var showingSheet : Bool = false
    @StateObject private var viewModel = HomeViewModel()
    @State private var detentHeight : CGFloat = 0
    @State private var shouldCreateEntry : Bool = false
    @State private var showProgress : Bool = false
    var body: some View {
        NavigationStack{
            ZStack{
                CustomColors.backgroundColor
                    .ignoresSafeArea()
                maincontent
                    .navigationTitle("Rejinote")
                    .navigationBarTitleDisplayMode(.inline)
                    .toolbarBackground(CustomColors.secondaryBackgroundColor.opacity(0.5) ,for: .navigationBar)
                    .toolbarBackgroundVisibility(.visible, for: .navigationBar)
                    .toolbar {
                        if showProgress{
                            progressSpin
                        }
                        addButton
                    }
                    .sheet(isPresented: $showingSheet){
                        shouldCreateEntry = true
                    } content : {
                        sheetContentView
                    }
                    .task (id : shouldCreateEntry){
                        guard shouldCreateEntry else {return}
                        showProgress = true
                        await viewModel.saveOrUpdateJournalEntry()
                        showProgress = false
                        shouldCreateEntry = false
                    }
                    .task {
                        await viewModel.retrieveAllJournalEntries()
                    }
            }
        }
        
    }
}

extension HomeView {
    private var maincontent : some View {
        ScrollView {
            cells
        }
        .overlay{
            if !viewModel.checkDataPresent() {
                emptyStateView
            }
        }
    }
    private var emptyStateView : some View {
        ContentUnavailableView {
            Label("No entries yet.", systemImage: "document")
                .foregroundStyle(CustomColors.secondaryTextColor)
        } description: {
            Text("No saved entries.")
        } actions: {
            Button("Create new entry"){
                showingSheet.toggle()
            }
            .buttonStyle(.bordered)
        }
    }
    private var sheetContentView : some View {
        ZStack{
            CustomColors.secondaryBackgroundColor.opacity(0.6)
                .ignoresSafeArea()
            AddEntryView(JournalText: $viewModel.journalContent, selectedRating: $viewModel.rating)
                .fixedSize(horizontal: false, vertical: true)
                .readAndBindHeight(to: $detentHeight)
        }
        
        .presentationDetents([.height(detentHeight)])
        .preferredColorScheme(.dark)
        .presentationDragIndicator(.visible)
        .presentationBackground(.ultraThinMaterial)
        
    }
    private var cells : some View {
        LazyVStack(alignment: .leading, spacing : 16){
            ForEach(viewModel.journalEntries) { entry in
                JournalCell(journalEntry: entry) {
                    showBottomSheetWithData(for: entry)
                }
                .contextMenu{
                    Button{
                        Task{
                            self.showProgress = true
                            await viewModel.deleteJournalEntry(journalEntry: entry)
                            self.showProgress = false
                        }
                    } label: {
                        Label("Delete",systemImage: "trash")
                    }
                }
                
            }
        }
        
        .padding(.horizontal,30)
        .padding(.vertical, 38)
    }
    private func showBottomSheetWithData(for entry : JournalEntry){
        viewModel.fillJournalData(for : entry)
        showingSheet.toggle()
    }
    private var addButton : some View {
        Button {
            showingSheet = true
        } label : {
            Image (systemName: "plus.app")
                .font(.system(size : 18, weight : .semibold))
        }
    }
    private var progressSpin : some View {
        ProgressView()
            .progressViewStyle(.circular)
            .tint(.accentColor)
    }
}
#Preview {
    HomeView()
        .environment(\.font,CustomFont.body)
}
