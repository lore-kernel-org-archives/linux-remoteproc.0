Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797939160;
	b=BaKsnLQs23rtVr/p/Sz8aQ6NtbGSGp/9JEWhH8i9muoPWTeYygARMlBpeIkzZuRoJICM
	 4dyfBhLuyhWJvPkQLFiPjyu1aW3lcDwchdDLRNGApiAesBBzSHH6CzlHMozTsdaaASPPO
	 Cvg9AJJKMIIT8Zsihntk9psgxp7R7+I9KoOQgvqAuRB0G+0Gdd/V+yiWMLtzstSg+6CUf
	 ElHmh159rCpM40FlFJH/6VETBP/YL/EKDs1L7wv6LG9Uxa37onK/aC1cCWIgrCd3HjFlQ
	 8r2qkkHaFTelRGOjYe67DxaxNrctGFHh/GLZZMXQGqz2gaqGS19g2T5i+CGsakIVX7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939160;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=y6+r9aD55Z+/1nsJQiOD/2a9ayvHc5E3c2EaZisSPJU=;
	b=BvkrgU0Guc1FvM3h0WXS3LZgBmRlG6mn0rwKIy0ob6YJTEJ/LgXtaiI0mkoOTUT0XPg9
	 aXi5C2VJeiFy+6yI60fqrSROjarILkX+9TslSpWPhbYmEfcli6FrWV6Fhjsc/QYBIdK1y
	 6mvDFfMh7JnlKMx7mhh5gv7NtkmDogt3+f7oDf0BAF0ow0HjPTdRbSh/6EXLBHYSUmI+4
	 UAdNvz1p+DdI9Uz402vdvridDVe39Ms0zU7yiquDnmDks+Lczt6mI5mQXCIJPyu3vaT2M
	 uobkX4oFTMO2OF+YKPLTK/bSsXPf/zND76mN1i0pkBhy5E7d2jUFd0xMsDHofKjkUzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="XPDFVw/M";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HrxsCZAs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5924D606A31A
	for <linux-remoteproc@vger.kernel.org>; Tue, 22 Dec 2026 11:32:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5924D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XPDFVw/M;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HrxsCZAs
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMB8qLK2236973
	for <linux-remoteproc@vger.kernel.org>; Tue, 22 Dec 2026 11:32:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	y6+r9aD55Z+/1nsJQiOD/2a9ayvHc5E3c2EaZisSPJU=; b=XPDFVw/MdauYGy8Z
	UM0UVNvi4avAapDENhBZOh7Ay46fDECMJQl270qzeOApPzBym+Yc0xvtX2/hxjV1
	TiJ5Oll78qF5zs3+9rU8d1x5ZtvZxj8z6IbjhXAjUY/inWj55iVHWrjbx2UaZRNR
	84BH5MBXmEfNLJHLuGOpYTp38Ba1yLMtJKNXwR+zxibhKsnDetVyeyDHW8HGFqK8
	kcvAvZxd5xSWEfRGzsR4XiYUxYAWHa7zi4wVpO1xWsQp1BXW1tPrMD51u87WFW1N
	32Nawu8VZ31xtgQlAyYMXjMIjL0BvW/MCwAuL3lxwEXJfVKBH9txzcLnwPa4FSdF
	NZ9REw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqr30828b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Tue, 22 Dec 2026 11:32:39 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b3fd219d07so650000a91.3
        for <linux-remoteproc@vger.kernel.org>; Tue, 22 Dec 2026 03:32:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797939159; x=1798543959; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y6+r9aD55Z+/1nsJQiOD/2a9ayvHc5E3c2EaZisSPJU=;
        b=HrxsCZAsN5PtuZd0xUh/wKog4MG9zg/Fav1T2DyvmuE3mYJGuhq6BRCn4EOdJksT+c
         iabyXMEVvVcWc/894wwGoYVCtcD5eCoczfBXCJT7pLQLRoNPeu11mpmFkGQzZep8sjZ3
         Do/ubv5DE5eQaJQXavtPKsxzhHbW6juDZFnw1An0wZ6DogRpSykBIZUDJLEoesf4JJDI
         WxRlXCAszVt9r/2pEf7JvxIVu/Qq+BcRyKmGewExiiawfF+eiX1gZmjFANK3xO+H0WVC
         yLGVQThgdIiJJ58GVzsQm2Rtusdhi8AMjXFtSmxAdoS01lGUwzcu6m+7ex5BGryOOstU
         0wUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797939159; x=1798543959;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y6+r9aD55Z+/1nsJQiOD/2a9ayvHc5E3c2EaZisSPJU=;
        b=PrnTQfsE1n7ZWbp4bdfdeQ/RXamJo5rm0zwRCG/OrT+I/5ZfkBPKdTfR7Br1IJ7VDx
         n6iXobvH8JY0Gi7IyBKFrHNyrVbFCXuBnhDnDvgBtemQxdhXPPPBwCLLMGMhnCOoGmzE
         wV8jZoqnTqqcwi5T70mGX+c75B1nppY3TdUpkjWqbgJTgBa+ZoHSQcwamhTRgWce54BW
         DYB0lDEfjXxz5hxBSyACqXoM4pm9OfTGOu6X3tXrBx0z9REiA7xgx6xbwhf7L18sdTxk
         bjnabi9+yazrp6ktn9Old811KDlr2Z2XQnhRW/GhYpXB3nw8jScx7tP4QCR0znr3hC79
         /V8A==
X-Forwarded-Encrypted: i=1; AL+hErE2EZ08vRyHVBCtWsNnS6cIx6aVUOtDr6MRzPkv3EGqV9bBehU+Hf3VrFA3ev3OZEIKAA9jbTp1UJu3BJnYbN7d@vger.kernel.org
X-Gm-Message-State: AB4q+uGze3oMF47/26c+/CPdqP+4WcXNHKovRBbzyeuilTr5iqNXFyRp
	8jM6TidaFzj1xzuj41TXBw94g56sdYtYCV5W+kVpPh6dRdB5weN7DitXgxWo+FoOkA4DcY/acfB
	M6hbdS6VT0ISN1jAo9jlG0LXYr3ZM1f7OoUKVuNfwn6UHMU0Pwr6AnOUAKp0G2YY7cgQRsVfG3p
	iDqmhd
X-Gm-Gg: AZFdTZeBMMDF/qWHHIw/XwwLYKstv0vaVqknadLYFKwhCPVSEBDzIzQ6l17pICupgpU
	9uyfVT0DdMqqiDZp5wQFS0PywGVoMAh9DOHC6KYTJxnDA4Q5so6Sci0Uqyc8liXVWjJQCFCp3Lm
	0Txr5guvkww3hvCg3SxtW7veJOVBYEpriIwyLDITrRs2alouA+nah5678wvk0TL2cJl0pP9xu15
	Q9in8/asl66CO0ZgWo8V2lDj+htPvMoDyRHezOOGCHhm+TwiWAqJvqueTx9p8NofpKiU5l96j8j
	ORubLL9VbyjwkPTPGwx3cbKojZNr6ip6McBlV8s1Pv9d47H89me3fM6m5I4cdkgEJvXzA+vkEEq
	9BDqujIL75w7wFHUf6NU+m1tqrp/ynLF5dNeiPr+jltmKKKfZQyK9DroY71QkEdjFDmo1HQhonl
	wzZTx5RHttBHJKNKQ=
X-Received: by 2002:a17:90b:55c8:b0:3b9:bd48:3322 with SMTP id 98e67ed59e1d1-3bbbb6bdc45mr1317443a91.51.1797939158770;
        Tue, 22 Dec 2026 03:32:38 -0800 (PST)
X-Received: by 2002:a17:90b:55c8:b0:3b9:bd48:3322 with SMTP id 98e67ed59e1d1-3bbbb6bdc45mr1317426a91.51.1797939158285;
        Tue, 22 Dec 2026 03:32:38 -0800 (PST)
Received: from [10.218.0.115] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd376a0c2sm378382a91.13.2026.12.22.03.32.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 03:32:37 -0800 (PST)
Message-ID: <dc293d5d-d207-44be-9011-2aac05e0a889@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 17:02:33 +0530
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
Subject: Re: [PATCH v4] remoteproc: qcom: Fix coredump segment addresses for
 relocatable firmware
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
References: <20261210-adsp_ss_dumps_parse-v4-1-297e8cce78cb@oss.qualcomm.com>
 <ce22b88e-f970-4022-8e69-57aab0c7ed83@oss.qualcomm.com>
Content-Language: en-US
From: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
In-Reply-To: <ce22b88e-f970-4022-8e69-57aab0c7ed83@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: KkAfIvUTZ3xYeZBlSJCurR8L3CS_rZ-1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyOSBTYWx0ZWRfX2MCpPiKSeYBa
 f0UdG+ONCu70I/vT4o9EEW5DOqrrxwG883okbp5DqOgfC5J4mPWQjJGrYzjCsa3B3B+dTKOvKOR
 SMPAr6KuIe1ntLhLLUl6Gza9YSQCJaI=
X-Proofpoint-GUID: KkAfIvUTZ3xYeZBlSJCurR8L3CS_rZ-1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyOSBTYWx0ZWRfX0XehVkmmJ28b
 7xnVvM6V5xMcq3SrJV0APP0Ngc/KIIZGoJMQBSMrFgv7TvjhXzZ/oBQi3zqJxDd7mEomYewocFt
 dPepzwCfgtuGKucFxrgykV4qNE7wn2LFV6OuL/ye3ygVJpi/rrtqPvKZQpUvK8akUrSm9ZSO3EG
 nkxMvGJ1ZfqtMwA4lVB/vjGwsN5KJGQnHEjZMcIyYPGia0EDDR/c4LBqAsgwoRckHxKvO89RGxk
 tlthBtQGtPZH+bKxZI0m796eHUzYmALB7Wm6XquSrtX4fNoDtwhou82nU6O1k8UE96lKXCd9Zz2
 TjNQL63jDKiWPnjTuD5AYIKDhVE6FW5CPnhD2InA5mGOeRdzSAo/mSkd3YREyL4qd8fsv0zR4wS
 +XTQVhd8/7DaQXFZTlVnspKarhnW3AbKAYqnbpoGtXtQROwINmVMCod1n+Y6RgRO1/SUhgbWaqx
 YqQj/VdneCdPdw/N+4A==
X-Authority-Analysis: v=2.4 cv=CLu/zhrD c=1 sm=1 tr=0 ts=6b2a5fd7 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=6HRt1J4Gfu1Z1apnpU0A:9 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 malwarescore=0 suspectscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220029



On 12/15/2026 2:38 PM, Konrad Dybcio wrote:
> On 12/10/26 1:45 PM, Anurag Pateriya wrote:
>> For relocatable Qualcomm firmware images, the loader places the image at
>> a runtime physical address that may differ from the ELF-linked base.
>> Coredump segments are registered using ELF-linked addresses, which the
>> coredump framework writes verbatim into the output ELF's p_paddr and
>> p_vaddr fields.
> 
> [...]
> 
> 
>> -	offset = da - adsp->mem_reloc;
>> +	offset = da - adsp->mem_phys;
> 
> Sashiko suggests we can now get rid of (dtb_)mem_reloc altogether
> 
> Konrad

correct. I will send the next version removing the unused fields i.e. 
dtb_mem_reloc and mem_reloc.

Thanks,
Anurag
