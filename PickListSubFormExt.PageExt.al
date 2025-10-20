pageextension 50149 PickListSubFormExt extends "Whse. Pick Subform"
{
    layout
    {
        addafter("Bin Code")
        {
            field(fldMy_Lot_No_; Rec."Lot No.")
            {
                ApplicationArea = all;
                Width = 15;
            }
        }
    }
    actions
    {
        addafter(SplitWhseActivityLine)
        {
            /*    group(Dispatch)
                {
            */
            action(Print_Label)
            {
                Caption = 'Print Label';
                //Promoted = true;
                //PromotedOnly = true;
                ApplicationArea = all;

                trigger OnAction()
                begin
                    if(Rec."Lot No." > '') and (Rec."Qty. to Handle" > 0)then begin
                        //Message('We can print a label - Lot No. ' + Rec."Lot No." + ', Qty. to Handle ' + Format(Rec."Qty. to Handle", 0, 0));
                        PickListSubFormRec."Activity Type":=Rec."Activity Type";
                        PickListSubFormRec."No.":=Rec."No.";
                        PickListSubFormRec."Line No.":=Rec."Line No.";
                        PickListSubFormRec.SetRecFilter();
                        Report.Run(50148, true, false, PickListSubFormRec);
                    end
                    else
                    begin
                        Message('We cannot print a label - Lot No. ' + Rec."Lot No." + ', Qty. to Handle ' + Format(Rec."Qty. to Handle", 0, 0));
                    end;
                end;
            }
            action(Assy_Label)
            {
                Caption = 'Assembly Label';
                //Promoted = true;
                //PromotedOnly = true;
                ApplicationArea = all;

                trigger OnAction()
                begin
                    if(Rec."Qty. to Handle" > 0)then begin //(Rec."Lot No." > '') and 
                        //Message('We can print a label - Lot No. ' + Rec."Lot No." + ', Qty. to Handle ' + Format(Rec."Qty. to Handle", 0, 0));
                        PickListSubFormRec."Activity Type":=Rec."Activity Type";
                        PickListSubFormRec."No.":=Rec."No.";
                        PickListSubFormRec."Line No.":=Rec."Line No.";
                        PickListSubFormRec.SetRecFilter();
                        Report.Run(50146, true, false, PickListSubFormRec);
                    end
                    else
                    begin
                        Message('We cannot print a label - Qty. to Handle ' + Format(Rec."Qty. to Handle", 0, 0)); //  Lot No. ' + Rec."Lot No." + ', 
                    end;
                end;
            }
            action(L3Find_Label)
            {
                Caption = 'L3 Find Label';
                //Promoted = true;
                //PromotedOnly = true;
                ApplicationArea = all;

                trigger OnAction()
                begin
                    if(Rec."Qty. to Handle" > 0)then begin // (Rec."Lot No." > '') and 
                        //Message('We can print a label - Lot No. ' + Rec."Lot No." + ', Qty. to Handle ' + Format(Rec."Qty. to Handle", 0, 0));
                        PickListSubFormRec."Activity Type":=Rec."Activity Type";
                        PickListSubFormRec."No.":=Rec."No.";
                        PickListSubFormRec."Line No.":=Rec."Line No.";
                        PickListSubFormRec.SetRecFilter();
                        Report.Run(50145, true, false, PickListSubFormRec);
                    end
                    else
                    begin
                        Message('We cannot print a label - Qty. to Handle ' + Format(Rec."Qty. to Handle", 0, 0)); //  Lot No. ' + Rec."Lot No." + ', 
                    end;
                end;
            }
            action(RR_TASK_Label)
            {
                Caption = 'RR TASK Label';
                //Promoted = true;
                //PromotedOnly = true;
                ApplicationArea = all;

                trigger OnAction()
                begin
                    if(Rec."Qty. to Handle" > 0)then begin // (Rec."Lot No." > '') and 
                        //Message('We can print a label - Lot No. ' + Rec."Lot No." + ', Qty. to Handle ' + Format(Rec."Qty. to Handle", 0, 0));
                        PickListSubFormRec."Activity Type":=Rec."Activity Type";
                        PickListSubFormRec."No.":=Rec."No.";
                        PickListSubFormRec."Line No.":=Rec."Line No.";
                        PickListSubFormRec.SetRecFilter();
                        Report.Run(50149, true, false, PickListSubFormRec);
                    end
                    else
                    begin
                        Message('We cannot print a label - Qty. to Handle ' + Format(Rec."Qty. to Handle", 0, 0)); //  Lot No. ' + Rec."Lot No." + ', 
                    end;
                end;
            }
        }
    }
    //  trigger OnAfterGetCurrRecord()
    //begin
    //    if (Rec."Lot No." > '') and (Rec."Qty. to Handle" > 0)
    //    then
    //        Message('We can print a label - Lot No. ' + Rec."Lot No." + ', Qty. to Handle ' + Format(Rec."Qty. to Handle", 0, 0))
    //    else
    //        Message('We cannot print a label - Lot No. ' + Rec."Lot No." + ', Qty. to Handle ' + Format(Rec."Qty. to Handle", 0, 0));
    //end;
    var PickListSubFormRec: Record "Warehouse Activity Line" temporary;
    JustPrintedThis: Text[1024];
    PrintThis: Text[1024];
    MyPrint: Boolean;
}
