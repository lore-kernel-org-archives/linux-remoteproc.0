Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796227133;
	b=WtGYlH7p6Mh1uVSsxSW0dVhtDL3VHckRG7qnJ37UgraRMds6olhQ6JH3VcaxLuVffvov
	 6kPQHHbwPqw0fIZUNuiKAkqedIxdzHJheHXj5oBmKaXDCRIbCDunt3/R4vQUV8iTAM6hY
	 gRbPCyAB35kakunk+awEcJtcG/JMtZtUZ1j23uvr6RpevrAcOzrEG5OSSdJ5qf7atkt6W
	 ajEQkf/N0OZr/EkVnZdCaU+qt3OAzbuvcuRUZ7dWlr13sZHKmMHtsIePDBqMKBT5ygGlV
	 jgkQMtnCUBoKoCE8qvfOyXwd3OgBZhd5KW4ulR51xEFgekpswq90mjt2SMcVOF8f6tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227133;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lh7m4Uxn19GxpJ4zUXXDEy81sBf8gPUF4fI6EIgpL7M=;
	b=Wx2FlraKNopYuJco2HB1ILA6epQSiTxQ8i0h/+cmwNbhJzu1pbObEgTtZwkkQdo14QvD
	 0PG/TRfAC1o+ylIQXqsSSX9beWwcPU6PF1a585eLfAjPb32TOXkiKuTcEVIpiiQ6mTwjz
	 VU9/7XZaODhRLQStbnKPjXmc/nW+w0ia1RKdLxNkxNy8ZsQFdtjuyX+yMjRX+uo7OV1sc
	 eiUD3yMH8LfQhq8XjHBVgp3PmhTZ3t6i7yxUSXEQajhM6vi5oAFeNFmwWrKfw8aiBZAfx
	 H9seNminqExmS4Djtw4THdejKFGwb+g3I7YFdC6II0Fireg7aZY/WZqQwp6VKHZwvnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eZulj5d6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="HX/qZQlQ";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 892CA606A330
	for <linux-remoteproc@vger.kernel.org>; Wed,  2 Dec 2026 15:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 892CA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eZulj5d6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HX/qZQlQ
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQHJL1054588
	for <linux-remoteproc@vger.kernel.org>; Wed, 2 Dec 2026 15:58:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lh7m4Uxn19GxpJ4zUXXDEy81sBf8gPUF4fI6EIgpL7M=; b=eZulj5d6sBmw8BhM
	UB3GcEk+MmmV66y/vDg3CI5nz6nc1xg3NTZVa6qH4XjWKm1HGWqACW+oSuFanuJo
	0aE9z0KvirG906CgixxgBHwBGZAqM3wwJuVfanRs25AepPhbwMvyzVUX5ENBZX52
	jdref1la27MnMCYzG9bIPFFhyLJt3qn6bg0TR8W8wTC4PFQ3FEhc7Xrk36SnvFkU
	PU7fzaJVaFmVOSFnt2b3xvmYTef0ZR+6ePQf9tJICFfEE/gsw7JXuW5aexBC46wD
	kWKeb0rSp0YoGwKKiVLO72E79aodz8AFy//BrCkGRLy8EKQB3viBhtY0b+F5rBhY
	fgjQxA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamhyrmfj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Wed, 02 Dec 2026 15:58:51 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9495a4540f2so97835685a.3
        for <linux-remoteproc@vger.kernel.org>; Wed, 02 Dec 2026 07:58:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796227131; x=1796831931; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lh7m4Uxn19GxpJ4zUXXDEy81sBf8gPUF4fI6EIgpL7M=;
        b=HX/qZQlQbMtC9r5gSetQ60Eblwx0CGZ2vr9vjhTfkRHbMFz1rJJqHZZGlbugRdu0aB
         YuWxWdzrSZVSALBQUpSwFjNQw02ywAkFTn0kYGc3G2plRXYrmGBCPkF64GKYdf+cSVne
         DsmB+adS+0hKNqICFVAikCt9e+ZWo/X6p0FnGCinkdECDs+YdL7R0v6cDgWkQ1+g4X0Z
         qTw7VCrHLThAHeTpvtmu65S4Ta4Lhpt7v4XuyeC1tWceHhaeHUt9WkQgiN+L0mfZAARL
         VX9dpgR82pPbNp02xXiaCffiZPXaIFp85U1klirXEKQzD34SeVNQV4iXNm9dMnEKWk+E
         Ymow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796227131; x=1796831931;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lh7m4Uxn19GxpJ4zUXXDEy81sBf8gPUF4fI6EIgpL7M=;
        b=bG5bWVUHBhx6ODA1Qvx9VFQQ7REKYYbQYrgyJ8Ql2NvV0SXXXEQFh5zcaFssKoVUjb
         Fqh8GyD/fiXPhteVww1XtqK6D1pRSpkqr6YaTd3fv1QlhPiCQvkDJOwKfDcOPjuG5e17
         hAgcJzCEarw5DDzPPj7n7+8CXaUMg8zuEq7tnarmc0pmOAWqGyw/nyk27tflzjigOOP8
         vUTBhWriGooQ13gE5pcnioEE+xZi4gLzoY3M2SS5KbaYgwEjURaxwGkdtZq0m4FBcxIa
         s7uiXeltORMyabzEPWu35YAnkyrxvT2IfbA3fHOPi21V2CLm9uIjdB5J9ZukR8BRGL7d
         h/cg==
X-Forwarded-Encrypted: i=1; AL+hErHvbRKoX87ux+XeCXLozqw99dWEH7rIPbebb4s+rKn6F3EYX6v2s+FyLg1FKCF3HpaiJ7shTc38fSgYzdGe7D94@vger.kernel.org
X-Gm-Message-State: APuU4Z+psMbUZDIZId9uyXLbs9L7XB8CBKai4rkntv+syqMRL9096bac
	1Z6MKarcKaq6MOKn9dlb2qThT7OwQpD5USwRlb5EqxgSTKW3agkFGdIGPNa+V2/pCXCm5/gn2r4
	yOXVI+Dlg+eC4KS5BvjoULG3MsejkO56aKGCTHLeJfRyI+F4hMEI8D2hNnZQeb3x1s5YVjdVP
X-Gm-Gg: AZFdTZeFX1P03wZkzIzyE5m8QVvRHU1jvjHj0PmgSnp7OkLdUK4XhVT9kddYXLMvDRZ
	iV3D9w4DieVG/8QvSZZjrd0/XaV0Qe/AMz5BRgwikfQh6yRMHHOWuAVhlL+NptEr+TwPsJ9vz+J
	MCB688OOTH7QKXlmi8YGe6O9giKNbh79zVA5+Nm/kCtHRxv6H0C/pXFXmGUU6+RqdN/dXDYGgKV
	KUXBgOjEsR3Lzp3tbRD2scSgamQmubM3hbDZHlS8ziQEp79BQC8SQEF9kJ5hacvGHkpoFPqgtwt
	Hpkbzq/rFj1y9IeYsxlwfA0ryyogsndzw19gA79guc+3HJb4Pq8UkpkS9dLHvDCY7qvipPl+qP3
	zekBPaLnCtSeAJhhGzuYMAWQO2TlsBfhnj59gK8ZKjNVKkmZ+iK5Ffyzbjjq4rCKmKcqPAA==
X-Received: by 2002:a05:620a:6695:b0:949:a3e7:e0e8 with SMTP id af79cd13be357-949bab1195fmr6269383085a.4.1796227130736;
        Wed, 02 Dec 2026 07:58:50 -0800 (PST)
X-Received: by 2002:a05:620a:6695:b0:949:a3e7:e0e8 with SMTP id af79cd13be357-949bab1195fmr6269378385a.4.1796227130165;
        Wed, 02 Dec 2026 07:58:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba37109b55sm15953867a12.32.2026.12.02.07.58.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 07:58:48 -0800 (PST)
Message-ID: <e1f73277-9f5a-4afd-9e53-6bd75059b725@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 16:58:46 +0100
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] arm64: dts: qcom: shikra: Enable CDSP & Modem cooling
To: Dipa Ramesh Mantre <dipa.mantre@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        gaurav.kohli@oss.qualcomm.com
References: <20260911-shikra_qmi_tmd-v1-0-96c1cca82f30@oss.qualcomm.com>
 <20260911-shikra_qmi_tmd-v1-2-96c1cca82f30@oss.qualcomm.com>
 <372be891-fa8b-4d17-a9d4-2d7becf1ad8f@oss.qualcomm.com>
 <20e8628b-4664-4b61-bf4c-bd25d7cd6775@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20e8628b-4664-4b61-bf4c-bd25d7cd6775@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 8xr99qtku7Pz1zAl-BAfkVXFv4YOgQoE
X-Proofpoint-ORIG-GUID: 8xr99qtku7Pz1zAl-BAfkVXFv4YOgQoE
X-Authority-Analysis: v=2.4 cv=EYBd0/mC c=1 sm=1 tr=0 ts=6b10403b cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=8IBfM4BFXQV3sICbr7wA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MyBTYWx0ZWRfX69nEqOfh/Cp1
 BnxZmv5LWAIYc25f+chhHD9rSmVYz74YHSdjth5XwBjKU5m/k4gJi1OA5yH4RGp7TS9zORao7F+
 w6wIX2bENkUEeR4fvoRlCxhQiVhCcnY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MyBTYWx0ZWRfX7l/qw6ch5pmj
 CvhFpPeEs8fF5qYPezuYpJRQsytw6gaQc8Z0WBJywqbxO9NQh0KX6pxj1jNdQT/fXOYLYS9PNtg
 nUJcyGDLoH23b7BB/Bt4aLLmhIvfZhsWED3D5Iudgo8wjtFqF0mPvml75r2YWhxGdt3Ywo0IB7b
 vWZIy8ymv9uM6QNungxIjN/IsZyy27K8KlZv4724r7F3/pF3+bg7svSYn4CFcQVWfJpBVMdU5M2
 1WE9jk1wvF9/hcuhbqvlk+DU+emtZ5rbP6bS3atSVlVuueEkAI/nduqCGvyZp0Z6rB8zi0QCzK8
 dCpj/mpFNJTsbmDLyr26n1CasK0GRchSWpFcWuJY9VPmcjFXGCEBgD2Ndragn1E2SuELG0ggI6K
 fQzQhsFL3BstCG4nNwbD7LOjxxr7IFdDkwU5Ox634+To8ytWZ2J94Qid2BMAwt0u8fzpkyw6JAL
 QQYmWwI9z5Snw1Qu32g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 spamscore=0 adultscore=0 bulkscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020063

On 11/3/26 10:45 AM, Dipa Ramesh Mantre wrote:
> 
> 
> On 10/20/2026 5:29 PM, Konrad Dybcio wrote:
>> On 9/11/26 7:03 AM, Dipa Ramesh Mantre wrote:
>>> Unlike the CPU, the CDSP/Modem does not throttle its speed automatically
>>> when it reaches high temperatures in shikra.
>>>
>>> Set up CDSP/Modem cooling by throttling the CDSP and modem when they
>>> reach 115°C using the QMI TMD cooling device framework.
>>>
>>> Signed-off-by: Dipa Ramesh Mantre <dipa.mantre@oss.qualcomm.com>
>>> ---
>>
>> [...]
>>
>>> -                nsp-critical {
>>> +                nsp_alert1: nsp-alert1 {
>>>                       temperature = <115000>;
>>> +                    hysteresis = <5000>;
>>> +                    type = "passive";
>>> +                };
>>
>> No "hot" points? And no throttling at all until 115?
> 
> For this target, no throttling is required until 115.

Lemans/Talos has 110=passive/115 trip points
Monaco has 115=passive/125=critical trip points
Kodiak has 90=hot/100=passive,110=crit trip points
Hamoa has 90=hot, 95=passive, 115=crit trip points

Surely there must be some reason for each platform having their
own magic thresholds, but no one so far managed to clearly convey
it..

Konrad
