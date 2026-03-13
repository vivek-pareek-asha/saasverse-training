import { LightningElement, api, track } from 'lwc';
import verifyAccount from '@salesforce/apex/CustomerVerificationService.verifyAccount';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import { RefreshEvent } from 'lightning/refresh';

export default class Button extends LightningElement {

    @api recordId;

    @track result;
    isLoading = false;

    verifyCustomer(){

        this.isLoading = true;

        verifyAccount({ accountId: this.recordId })
        .then(res => {

            this.result = res;

            let message =
            `Status: ${res.verificationStatus}\n` +
            `Score: ${res.customerScore}\n` +
            `Risk: ${res.riskLevel}`;

            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Customer Verification Complete',
                    message: message,
                    variant: 'success',
                    mode: 'sticky'
                })
            );

            this.dispatchEvent(new RefreshEvent());

        })
        .catch(error => {

            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Verification Failed',
                    message: error.body ? error.body.message : error.message,
                    variant: 'error'
                })
            );

        })
        .finally(()=>{
            this.isLoading = false;
        });
    }
}