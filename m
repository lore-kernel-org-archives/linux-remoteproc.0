Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886966;
	b=Rf/WjygD7naNED+hRC5XjegS0W6LrBWgzL9ipVodH6ASzl2l12DXu+0rhFUtbNuE0efd
	 Ygefz2A4IJ3t1urOLCdY0/0o9R7kfyGKzLVw+Rbi8pZDNgnIGSHXuXc3nnyFNgXtiCbk1
	 Jk8wJHRhwl2VnlQNrj66Xhp8FEZ/f91nfVDULh18suzUN8zpf/GcmN1bUh0sXXwHdexhX
	 73SkcAbPZ6KSNzdj1NE6jGZWSDvm5asYE8iz09WeiSz9GRGC9/++r0LxGDjrjgU+SFsjf
	 OJcBXH4iaBOzfPz44vd/jf9x0A2XtEeE9d7XMS9eU8v+bTRPGTWdIOYHhfXPyA/8lXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886966;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+wqeYX5B4kMaZW/ECyw9NBnVFqKEZp5W1sGygC5ONhE=;
	b=E6oCJJZRcVTREfRpmOoMOXtz4jTOCb4kS+RZN0ZYPH2H9tbpjRyFCQI2O769gWM1bXm5
	 rJ4WFmXclMUBWSqz+wq3PMuGQO/jsQzddsPPGc0G/5MhRzIKIs5irZ4CkSmj8hl+osLfO
	 M4N6w/RF76xnUjGlSNoxwEN8KAQdj1laYkQ8OKFg5eeuIm1pwDWcSNf59Lt1R93Ya6ubj
	 ZJCYgTJfG9skVXxzSKuL8Ijed3ddDSoKHXSnWFSNSNYU4FEj+hRi6X/VtTc0NiIUTTJ3X
	 SUyjvzATfjKAuxUGFhjQW+At1IVMS1jdghzRGeKp5YcOBPQ85e7fCtxTQNqDHuBl1VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IbxQg3ju;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="C0ozWG/M";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AED8606A323
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 07:16:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AED8606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IbxQg3ju;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C0ozWG/M
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA3YNrd3562454
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 07:16:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+wqeYX5B4kMaZW/ECyw9NBnVFqKEZp5W1sGygC5ONhE=; b=IbxQg3juyP19h2W7
	4/8TNkj3bKplvmdm4dIMQ5FShwTVIHTc4nBWDnLpkYmjZmeOSAL8501oZDuLvdzo
	Jh+BNx3uaRsRiDzk7QwodCD5sTplZH9ogn5VXnxmoXeWBdOUtAzfYlI/rpKAsRJS
	9ddrWLa5zizbsnwrutIetVy1QESuTIRAYsFKW13w7j1yQfVlVOrFpcUfAW5espaR
	Ul7nhFpQltUI42IZH0Y5PNfjuppOzDZFu1VOnLqPDOxyUbyguRupHNP0KAtnotMY
	ulxaU+5tCZkb+kd/3Q2O+DQ7CpHlpg6EULmaseCTRHAauw45RaXsKn2QdTSFzF5f
	aAqq6Q==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfdbpt5kk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 07:16:04 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b84b20cb30so1690412a91.0
        for <linux-remoteproc@vger.kernel.org>; Wed, 09 Dec 2026 23:16:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796886964; x=1797491764; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+wqeYX5B4kMaZW/ECyw9NBnVFqKEZp5W1sGygC5ONhE=;
        b=C0ozWG/MN+/Pw0QZFR+Og+glpfhQKC9/bLWA/AQXIHn7ZjQqP4o+WK/6USynLB9e9r
         GCI+T4m/6J8EyVxOpWD4Me1H2W2porcQutiUpgsMB79ZYXv4i882jT1yj/ScAXq+p9fW
         R4Jr3O3VJv1XgWMyMgDbS3Acw9P1NntmkYtL1dORICYxYjr/Pn7b29ayQAeS7QveHEpq
         QjN3eJEnp4F2UGWMKzmuFQ5Lbu1kECODz/F4ZALtWlHPDekm+mJY2rVdMKJbcCzmkBcU
         11/fYVUpRV90Q7sgRFClobuOYx7gJU5+Lw1XYhuu70iFaSo0fJDmR+ReVdqafOOnmvcm
         nXSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796886964; x=1797491764;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+wqeYX5B4kMaZW/ECyw9NBnVFqKEZp5W1sGygC5ONhE=;
        b=1BGvJxW1LrBwg0abdfGSlpmBD+icS3Qs1upO5Q7WQUf7Sn+Gx8DgIQ+Hh4n3f3Bto0
         LR3hXhkhRjekDjPnDqn/oLGpi+mL6YvhXxrt9VNl3EG03DRZbaFsm5L/gyZRb7SYCJlt
         x8/J64ApaXZUCAgcz/SfxuPaU9aw7iL9MCMcsWFJz/+5Qm7Xoo/B7WGUZ0OgsreRMzRU
         SUa7mhUzUxmRWX5OEXwuOQ2hUmFwFfEVALDIVcN/Yeyoi43XnhkUMG/BvecC7e5aeURg
         rfOBWVXexMBLGWtPiyl340AdOeXE0ZKvarqS015XAD4RU/rn2SnfUZui8ycZhn1ADdy+
         RKXg==
X-Forwarded-Encrypted: i=1; AL+hErFG4uwtMsmNIQVFsADxd+kKi3lLKchwSs1NII1gMkE2uU0pQyibCc2SVIi9MNm6RpEuOBfQ+kL//lXUmvcGtwWa@vger.kernel.org
X-Gm-Message-State: AB4q+uGkuW0mIZqWKJ5agslFKDcBJx/Lu15iZXfb88Yf1kU6lklsCuQW
	YOT0KyXm4F35AZFoCtzxnefsK3yKKQPETY8JJ6fNZR+Usbh2EnDjmxKTRRuyMWtf7fOECfkMVHs
	ckkWJmbKP+l/ZlFVgqJnclyfuAPuX4sSg6KSkQZicPuGOHYK8DTzg02zzuzLgBx4uEketmoBn
X-Gm-Gg: AZFdTZcEYraK7V7EqFSIjaRPCES9+/lNGhL1wzSKT19Sd0x53HcDICbLkOmPPc1zio4
	23Ai+Rt1qF/JW8DmI6MXAew9/7dJhck1qEeUtibOX0W3AOmEIy8+QETGAkNOLSB3usTTCY1WAmK
	Vhak65fnI7jQxh7J8/BwMaeDngHGXdCAiqNUntkzqESIt+6L7WVvX+n1UJhe7Zlvny94Y670385
	GmNwYy0LYjWCE4mueomVXp2JMexqc3n3uhgc71ygZlQ+1E1DGBbbcLT8X9Qsrp0/zwtL/mAxc3a
	cO/399BytyyR3cCvbyCQfvPjIEwsM2sQjWmeXPpi2Az7ncLfNx/xzP/DBZCX22dgsUpa8K901z8
	cA+4mLh5qNDtm4XgIiCNTK+gLQxkw99hOX62WnGwhG4qbTkCjyaZtC2PUIrxauk2+yRkfWmvWW0
	njB9agI+8FgA5jDrIoSXG0uqBeeoty+rlKNjSXcMAsNq86wjFmhRsjvAGfCRQKbg==
X-Received: by 2002:a17:90b:54d0:b0:3b4:a63:d55c with SMTP id 98e67ed59e1d1-3b86f3cca57mr4918831a91.30.1796886963811;
        Wed, 09 Dec 2026 23:16:03 -0800 (PST)
X-Received: by 2002:a17:90b:54d0:b0:3b4:a63:d55c with SMTP id 98e67ed59e1d1-3b86f3cca57mr4918809a91.30.1796886963251;
        Wed, 09 Dec 2026 23:16:03 -0800 (PST)
Received: from [10.149.122.146] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f91e126sm1183998a91.3.2026.12.09.23.15.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 23:16:02 -0800 (PST)
Message-ID: <857a0f5d-8df8-43a6-b9aa-9103cc0aea66@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:45:57 +0530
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
Subject: Re: [PATCH v4 2/4] remoteproc: qcom: pas: Support secondary images
To: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261126-oob-support-glymur-v4-0-ad4ec5dd4b0a@oss.qualcomm.com>
 <20261126-oob-support-glymur-v4-2-ad4ec5dd4b0a@oss.qualcomm.com>
 <20261209181952.stoozpxahkltf7j3@hu-mojha-hyd.qualcomm.com>
Content-Language: en-US
From: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
In-Reply-To: <20261209181952.stoozpxahkltf7j3@hu-mojha-hyd.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyOCBTYWx0ZWRfXzm57drTVpsPM
 TAbi+dUhwYtyRoTdNQ1L8ZXzgYzZZy39DjFXzhBHXjPIB6bgu3n9QtjzaEjtH/aC7ZNo/YCSOAa
 F/DQ99ShHymx6/GbKXopU/dX40yNYrY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyOCBTYWx0ZWRfX7/uo83QFkXNV
 vOVYWpbMjeG7IV7xIygyzC1+XEylxBIponIjGnU+4HxS5CmHyy8Ex78occ2yVh7N+1YIsAmZwde
 Gt3bk20/CWfBu5uVGCeJp/+go34VUMNVqZD1UNfkAje62Zgj9uLihmBG+LiQcFQhlL62RO7etq8
 lm+ZCnWodk/y9EGHY5aw0DF11i/MRQSZrrJ94c976ZmLJYAQ2ktA2bXsiNUeuZEYloEhjxFQa4J
 tZlFYPn2GSwPJvEiNVknmAVeiBUN8VmLVhoUAaaCCPv41RJY/p1IaozkZErzArB2Y4CC+5A3i5d
 2XvYRtCAPiCb7ReedPP2Rut4EXRNS9Rr3rVczCZK96gcCVOGQbjvKQ0v328jmObpJVozulDu6Rs
 PXt3H7paFRuBSBzc1qqtGxDVbvmOYLQ5U0Z84L/bPu8M9Z9ZbJ5SGqaEUlzdCYZ4YK0lTzAMFsU
 uAxRtFYy1FnhxNm5Vdw==
X-Proofpoint-ORIG-GUID: 4sd_2waIIdMeSqE1ElY1RcN4JQWb-7vW
X-Authority-Analysis: v=2.4 cv=ZYKIpcVA c=1 sm=1 tr=0 ts=6b1a51b4 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=2MLY1pMsTCD8lrIXf04A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: 4sd_2waIIdMeSqE1ElY1RcN4JQWb-7vW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0
 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100028



On 12/9/2026 11:49 PM, Mukesh Ojha wrote:
> On Thu, Nov 26, 2026 at 12:43:55PM +0530, Anvesh Jain P wrote:
>> The Out-of-Band Management Subsystem (OOBMSS) is managed by a common
>> remote processor and consists of two Zephyr subsystems:
>>
>> +----------------------------------------------------------+
>> |                         OOBMSS                           |
>> |                                                          |
>> |  +------------------------+  +------------------------+  |
>> |  | OOB-TEE                |  | OOB-Non-Secure         |  |
>> |  | Primary processor      |  | Auxiliary processor    |  |
>> |  | Primary image and DTB  |  | Secondary image and DTB|  |
>> |  +------------------------+  +------------------------+  |
>> +----------------------------------------------------------+
>>
>> The primary processor is the Out-of-Band Trusted Execution Environment
>> (OOB-TEE) processor. The OOB-Non-Secure processor is an auxiliary processor
>> that depends on the primary processor and cannot function independently.
>>
>> The PAS remoteproc driver currently supports one primary image and its
>> optional DTB. OOBMSS additionally requires the secondary image and DTB
>> to be loaded, authenticated, mapped, shut down, and released through
>> their own PAS identifiers and carveouts.
>>
>> Add generic PAS support for loading, authenticating, and mapping a
>> secondary image and its DTB, then shutting down and releasing both while
>> keeping the existing primary-image lifecycle unchanged.
>>
>> Reviewed-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
>> Signed-off-by: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
>> ---
>>  drivers/remoteproc/qcom_q6v5_pas.c | 264 +++++++++++++++++++++++++++++++++----
>>  1 file changed, 235 insertions(+), 29 deletions(-)
>>
>> diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
>> index e7dfad27e526..1e51371e445f 100644
>> --- a/drivers/remoteproc/qcom_q6v5_pas.c
>> +++ b/drivers/remoteproc/qcom_q6v5_pas.c
>> @@ -56,8 +56,12 @@ struct qcom_pas_data {
>>  	int crash_reason_smem;
>>  	const char *firmware_name;
>>  	const char *dtb_firmware_name;
>> +	const char *secondary_firmware_name;
>> +	const char *secondary_dtb_firmware_name;
>>  	int pas_id;
>>  	int dtb_pas_id;
>> +	int secondary_pas_id;
>> +	int secondary_dtb_pas_id;
>>  	int lite_pas_id;
>>  	int lite_dtb_pas_id;
>>  	unsigned int minidump_id;
>> @@ -104,8 +108,12 @@ struct qcom_pas {
>>  	int proxy_pd_count;
>>  
>>  	const char *dtb_firmware_name;
>> +	const char *secondary_firmware_name;
>> +	const char *secondary_dtb_firmware_name;
>>  	int pas_id;
>>  	int dtb_pas_id;
>> +	int secondary_pas_id;
>> +	int secondary_dtb_pas_id;
>>  	int lite_pas_id;
>>  	int lite_dtb_pas_id;
>>  	unsigned int minidump_id;
>> @@ -116,17 +124,25 @@ struct qcom_pas {
>>  
>>  	const struct firmware *firmware;
>>  	const struct firmware *dtb_firmware;
>> +	const struct firmware *secondary_firmware;
>> +	const struct firmware *secondary_dtb_firmware;
>>  
>>  	phys_addr_t mem_phys;
>>  	phys_addr_t dtb_mem_phys;
>> +	phys_addr_t secondary_mem_phys;
>> +	phys_addr_t secondary_dtb_mem_phys;
>>  	phys_addr_t mem_reloc;
>>  	phys_addr_t dtb_mem_reloc;
>> +	phys_addr_t secondary_mem_reloc;
>> +	phys_addr_t secondary_dtb_mem_reloc;
>>  	phys_addr_t region_assign_phys[MAX_ASSIGN_COUNT];
>>  
>>  	void __iomem *mem_region;
>>  
>>  	size_t mem_size;
>>  	size_t dtb_mem_size;
>> +	size_t secondary_mem_size;
>> +	size_t secondary_dtb_mem_size;
>>  	size_t region_assign_size[MAX_ASSIGN_COUNT];
>>  
>>  	int region_assign_idx;
>> @@ -144,6 +160,8 @@ struct qcom_pas {
>>  
>>  	struct qcom_pas_context *pas_ctx;
>>  	struct qcom_pas_context *dtb_pas_ctx;
>> +	struct qcom_pas_context *secondary_pas_ctx;
>> +	struct qcom_pas_context *secondary_dtb_pas_ctx;
>>  
>>  	struct qmi_tmd_client *tmd_inst;
>>  };
>> @@ -226,19 +244,37 @@ static void qcom_pas_pds_disable(struct qcom_pas *pas, struct device **pds,
>>  	}
>>  }
>>  
>> -static int qcom_pas_shutdown_poll_decrypt(struct qcom_pas *pas)
>> +static int qcom_pas_shutdown_poll_decrypt(int pas_id)
>>  {
>>  	unsigned int retry_num = 50;
>>  	int ret;
>>  
>>  	do {
>>  		msleep(QCOM_PAS_DECRYPT_SHUTDOWN_DELAY_MS);
>> -		ret = qcom_pas_shutdown(pas->pas_id);
>> +		ret = qcom_pas_shutdown(pas_id);
>>  	} while (ret == -EINVAL && --retry_num);
>>  
>>  	return ret;
>>  }
>>  
>> +static void qcom_pas_release_firmware(struct qcom_pas *pas)
>> +{
>> +	if (pas->dtb_firmware) {
>> +		release_firmware(pas->dtb_firmware);
>> +		pas->dtb_firmware = NULL;
>> +	}
>> +
>> +	if (pas->secondary_firmware) {
>> +		release_firmware(pas->secondary_firmware);
>> +		pas->secondary_firmware = NULL;
>> +	}
>> +
>> +	if (pas->secondary_dtb_firmware) {
>> +		release_firmware(pas->secondary_dtb_firmware);
>> +		pas->secondary_dtb_firmware = NULL;
>> +	}
>> +}
>> +
>>  static int qcom_pas_unprepare(struct rproc *rproc)
>>  {
>>  	struct qcom_pas *pas = rproc->priv;
>> @@ -252,6 +288,10 @@ static int qcom_pas_unprepare(struct rproc *rproc)
>>  	qcom_pas_metadata_release(pas->pas_ctx);
>>  	if (pas->dtb_pas_id)
>>  		qcom_pas_metadata_release(pas->dtb_pas_ctx);
>> +	if (pas->secondary_pas_id)
>> +		qcom_pas_metadata_release(pas->secondary_pas_ctx);
>> +	if (pas->secondary_dtb_pas_id)
>> +		qcom_pas_metadata_release(pas->secondary_dtb_pas_ctx);
>>  
>>  	return 0;
>>  }
>> @@ -269,19 +309,29 @@ static int qcom_pas_load(struct rproc *rproc, const struct firmware *fw)
>>  	if (pas->lite_dtb_pas_id)
>>  		qcom_pas_shutdown(pas->lite_dtb_pas_id);
>>  
>> -	if (pas->dtb_pas_id) {
>> -		ret = request_firmware(&pas->dtb_firmware, pas->dtb_firmware_name, pas->dev);
>> +	if (pas->secondary_dtb_pas_id) {
>> +		ret = request_firmware(&pas->secondary_dtb_firmware,
>> +				       pas->secondary_dtb_firmware_name, pas->dev);
>> +		if (ret) {
>> +			qcom_pas_release_firmware(pas);
>> +			return ret;
>> +		}
>> +	}
>> +
>> +	if (pas->secondary_pas_id) {
>> +		ret = request_firmware(&pas->secondary_firmware,
>> +				       pas->secondary_firmware_name, pas->dev);
>>  		if (ret) {
>> -			dev_err(pas->dev, "request_firmware failed for %s: %d\n",
>> -				pas->dtb_firmware_name, ret);
>> +			qcom_pas_release_firmware(pas);
>>  			return ret;
>>  		}
>> +	}
>>  
>> -		ret = qcom_mdt_pas_load(pas->dtb_pas_ctx, pas->dtb_firmware,
>> -					pas->dtb_firmware_name, &pas->dtb_mem_reloc);
>> +	if (pas->dtb_pas_id) {
>> +		ret = request_firmware(&pas->dtb_firmware, pas->dtb_firmware_name,
>> +				       pas->dev);
>>  		if (ret) {
>> -			qcom_pas_metadata_release(pas->dtb_pas_ctx);
>> -			release_firmware(pas->dtb_firmware);
>> +			qcom_pas_release_firmware(pas);
>>  			return ret;
>>  		}
>>  	}
>> @@ -338,10 +388,51 @@ static int qcom_pas_start(struct rproc *rproc)
>>  			goto disable_cx_supply;
>>  	}
>>  
>> +	if (pas->secondary_dtb_pas_id) {
>> +		ret = qcom_mdt_pas_load(pas->secondary_dtb_pas_ctx,
>> +					pas->secondary_dtb_firmware,
>> +					pas->secondary_dtb_firmware_name,
>> +					&pas->secondary_dtb_mem_reloc);
>> +		if (ret)
>> +			goto release_secondary_dtb_metadata;
>> +
>> +		ret = qcom_pas_map_carveout(rproc, pas->secondary_dtb_mem_phys,
>> +					    pas->secondary_dtb_mem_size);
>> +		if (ret)
>> +			goto release_secondary_dtb_metadata;
>> +
>> +		ret = qcom_pas_prepare_and_auth_reset(pas->secondary_dtb_pas_ctx);
>> +		if (ret)
>> +			goto unmap_secondary_dtb_carveout;
>> +	}
>> +
>> +	if (pas->secondary_pas_id) {
>> +		ret = qcom_mdt_pas_load(pas->secondary_pas_ctx,
>> +					pas->secondary_firmware,
>> +					pas->secondary_firmware_name,
>> +					&pas->secondary_mem_reloc);
>> +		if (ret)
>> +			goto release_secondary_metadata;
>> +
>> +		ret = qcom_pas_map_carveout(rproc, pas->secondary_mem_phys,
>> +					    pas->secondary_mem_size);
>> +		if (ret)
>> +			goto release_secondary_metadata;
>> +
>> +		ret = qcom_pas_prepare_and_auth_reset(pas->secondary_pas_ctx);
>> +		if (ret)
>> +			goto unmap_secondary_carveout;
>> +	}
>> +
>>  	if (pas->dtb_pas_id) {
>> +		ret = qcom_mdt_pas_load(pas->dtb_pas_ctx, pas->dtb_firmware,
>> +					pas->dtb_firmware_name, &pas->dtb_mem_reloc);
>> +		if (ret)
>> +			goto release_dtb_metadata;
>> +
>>  		ret = qcom_pas_map_carveout(rproc, pas->dtb_mem_phys, pas->dtb_mem_size);
>>  		if (ret)
>> -			goto disable_px_supply;
>> +			goto release_dtb_metadata;
>>  
>>  		ret = qcom_pas_prepare_and_auth_reset(pas->dtb_pas_ctx);
>>  		if (ret) {
>> @@ -379,6 +470,11 @@ static int qcom_pas_start(struct rproc *rproc)
>>  	qcom_pas_metadata_release(pas->pas_ctx);
>>  	if (pas->dtb_pas_id)
>>  		qcom_pas_metadata_release(pas->dtb_pas_ctx);
>> +	if (pas->secondary_pas_id)
>> +		qcom_pas_metadata_release(pas->secondary_pas_ctx);
>> +	if (pas->secondary_dtb_pas_id)
>> +		qcom_pas_metadata_release(pas->secondary_dtb_pas_ctx);
>> +	qcom_pas_release_firmware(pas);
>>  
>>  	/* firmware is used to pass reference from qcom_pas_start(), drop it now */
>>  	pas->firmware = NULL;
>> @@ -390,12 +486,32 @@ static int qcom_pas_start(struct rproc *rproc)
>>  release_pas_metadata:
>>  	qcom_pas_metadata_release(pas->pas_ctx);
>>  	if (pas->dtb_pas_id)
>> -		qcom_pas_metadata_release(pas->dtb_pas_ctx);
>> -
>> +		qcom_pas_shutdown(pas->dtb_pas_id);
>>  unmap_dtb_carveout:
>>  	if (pas->dtb_pas_id)
>> -		qcom_pas_unmap_carveout(rproc, pas->dtb_mem_phys, pas->dtb_mem_size);
>> -disable_px_supply:
>> +		qcom_pas_unmap_carveout(rproc, pas->dtb_mem_phys,
>> +					pas->dtb_mem_size);
>> +release_dtb_metadata:
>> +	if (pas->dtb_pas_id)
>> +		qcom_pas_metadata_release(pas->dtb_pas_ctx);
>> +	if (pas->secondary_pas_id)
>> +		qcom_pas_shutdown(pas->secondary_pas_id);
>> +unmap_secondary_carveout:
>> +	if (pas->secondary_pas_id)
>> +		qcom_pas_unmap_carveout(rproc, pas->secondary_mem_phys,
>> +					pas->secondary_mem_size);
>> +release_secondary_metadata:
>> +	if (pas->secondary_pas_id)
>> +		qcom_pas_metadata_release(pas->secondary_pas_ctx);
>> +	if (pas->secondary_dtb_pas_id)
>> +		qcom_pas_shutdown(pas->secondary_dtb_pas_id);
>> +unmap_secondary_dtb_carveout:
>> +	if (pas->secondary_dtb_pas_id)
>> +		qcom_pas_unmap_carveout(rproc, pas->secondary_dtb_mem_phys,
>> +					pas->secondary_dtb_mem_size);
>> +release_secondary_dtb_metadata:
>> +	if (pas->secondary_dtb_pas_id)
>> +		qcom_pas_metadata_release(pas->secondary_dtb_pas_ctx);
>>  	if (pas->px_supply)
>>  		regulator_disable(pas->px_supply);
>>  disable_cx_supply:
>> @@ -409,6 +525,7 @@ static int qcom_pas_start(struct rproc *rproc)
>>  	qcom_pas_pds_disable(pas, pas->proxy_pds, pas->proxy_pd_count);
>>  disable_irqs:
>>  	qcom_q6v5_unprepare(&pas->q6v5);
>> +	qcom_pas_release_firmware(pas);
>>  
>>  	/* firmware is used to pass reference from qcom_pas_start(), drop it now */
>>  	pas->firmware = NULL;
>> @@ -440,9 +557,30 @@ static int qcom_pas_stop(struct rproc *rproc)
>>  	if (ret == -ETIMEDOUT)
>>  		dev_err(pas->dev, "timed out on wait\n");
>>  
>> +	if (pas->secondary_pas_id) {
>> +		ret = qcom_pas_shutdown(pas->secondary_pas_id);
>> +		if (ret && pas->decrypt_shutdown)
>> +			ret = qcom_pas_shutdown_poll_decrypt(pas->secondary_pas_id);
>> +		if (ret)
>> +			dev_err(pas->dev, "failed to shutdown secondary: %d\n", ret);
>> +
>> +		qcom_pas_unmap_carveout(rproc, pas->secondary_mem_phys,
>> +					pas->secondary_mem_size);
>> +	}
>> +
>> +	if (pas->secondary_dtb_pas_id) {
>> +		ret = qcom_pas_shutdown(pas->secondary_dtb_pas_id);
> 
> The return value is overridden here. Check how it is done in `pas_id` and
> `dtb_pas_id`.
> 
> It was also reported in Sasiko.
> 
> The other Sasiko error partly solved with [1].  Base your changes on
> it and mention that your change depends on it and do the change
> for secondary dtb firmware accordingly.
> 
> [1]
> https://lore.kernel.org/lkml/20261022-b4-qcom_pas_dtb_fw_release-v1-1-d92d84a05544@oss.qualcomm.com/
> 
>

Thanks, I was planning to fix it in a separate series. Since the partial
fix for this is already present, I will also include the fix for
secondary images in the next series, along with the shutdown
error-propagation fix. I will base the secondary-DTB firmware fix on [1]
and note the dependency.

>> +		if (ret)
>> +			dev_err(pas->dev,
>> +				"failed to shutdown secondary dtb: %d\n", ret);
>> +
>> +		qcom_pas_unmap_carveout(rproc, pas->secondary_dtb_mem_phys,
>> +					pas->secondary_dtb_mem_size);
>> +	}
>> +
>>  	ret = qcom_pas_shutdown(pas->pas_id);
>>  	if (ret && pas->decrypt_shutdown)
>> -		ret = qcom_pas_shutdown_poll_decrypt(pas);
>> +		ret = qcom_pas_shutdown_poll_decrypt(pas->pas_id);
>>  
>>  	if (ret)
>>  		dev_err(pas->dev, "failed to shutdown: %d\n", ret);
>> @@ -752,23 +890,59 @@ static int qcom_pas_alloc_memory_region(struct qcom_pas *pas)
>>  	if (IS_ERR(pas->pas_ctx))
>>  		return PTR_ERR(pas->pas_ctx);
>>  
>> -	if (!pas->dtb_pas_id)
>> -		return 0;
>> +	if (pas->dtb_pas_id) {
>> +		ret = of_reserved_mem_region_to_resource(pas->dev->of_node, 1, &res);
>> +		if (ret) {
>> +			dev_err(pas->dev, "unable to resolve dtb memory-region\n");
>> +			return ret;
>> +		}
>>  
>> -	ret = of_reserved_mem_region_to_resource(pas->dev->of_node, 1, &res);
>> -	if (ret) {
>> -		dev_err(pas->dev, "unable to resolve dtb memory-region\n");
>> -		return ret;
>> +		pas->dtb_mem_phys = res.start;
>> +		pas->dtb_mem_reloc = res.start;
>> +		pas->dtb_mem_size = resource_size(&res);
>> +
>> +		pas->dtb_pas_ctx =
>> +			devm_qcom_pas_context_alloc(pas->dev, pas->dtb_pas_id,
>> +						    pas->dtb_mem_phys,
>> +						    pas->dtb_mem_size);
>> +		if (IS_ERR(pas->dtb_pas_ctx))
>> +			return PTR_ERR(pas->dtb_pas_ctx);
>>  	}
>>  
>> -	pas->dtb_mem_phys = pas->dtb_mem_reloc = res.start;
>> -	pas->dtb_mem_size = resource_size(&res);
>> +	if (pas->secondary_pas_id) {
>> +		ret = of_reserved_mem_region_to_resource(pas->dev->of_node, 2, &res);
>> +		if (ret)
>> +			return ret;
>> +
>> +		pas->secondary_mem_phys = res.start;
>> +		pas->secondary_mem_reloc = res.start;
>> +		pas->secondary_mem_size = resource_size(&res);
>> +
>> +		pas->secondary_pas_ctx =
>> +			devm_qcom_pas_context_alloc(pas->dev, pas->secondary_pas_id,
>> +						    pas->secondary_mem_phys,
>> +						    pas->secondary_mem_size);
>> +		if (IS_ERR(pas->secondary_pas_ctx))
>> +			return PTR_ERR(pas->secondary_pas_ctx);
>> +	}
>>  
>> -	pas->dtb_pas_ctx = devm_qcom_pas_context_alloc(pas->dev, pas->dtb_pas_id,
>> -						       pas->dtb_mem_phys,
>> -						       pas->dtb_mem_size);
>> -	if (IS_ERR(pas->dtb_pas_ctx))
>> -		return PTR_ERR(pas->dtb_pas_ctx);
>> +	if (pas->secondary_dtb_pas_id) {
>> +		ret = of_reserved_mem_region_to_resource(pas->dev->of_node, 3, &res);
>> +		if (ret)
>> +			return ret;
>> +
>> +		pas->secondary_dtb_mem_phys = res.start;
>> +		pas->secondary_dtb_mem_reloc = res.start;
>> +		pas->secondary_dtb_mem_size = resource_size(&res);
>> +
>> +		pas->secondary_dtb_pas_ctx =
>> +			devm_qcom_pas_context_alloc(pas->dev,
>> +						    pas->secondary_dtb_pas_id,
>> +						    pas->secondary_dtb_mem_phys,
>> +						    pas->secondary_dtb_mem_size);
>> +		if (IS_ERR(pas->secondary_dtb_pas_ctx))
>> +			return PTR_ERR(pas->secondary_dtb_pas_ctx);
>> +	}
>>  
>>  	return 0;
>>  }
>> @@ -910,6 +1084,8 @@ static int qcom_pas_probe(struct platform_device *pdev)
>>  	struct rproc *rproc;
>>  	struct device_node *node;
>>  	const char *fw_name, *dtb_fw_name = NULL;
>> +	const char *secondary_fw_name = NULL;
>> +	const char *secondary_dtb_fw_name = NULL;
>>  	const struct rproc_ops *ops = &qcom_pas_ops;
>>  	int ret;
>>  
>> @@ -934,6 +1110,24 @@ static int qcom_pas_probe(struct platform_device *pdev)
>>  			return ret;
>>  	}
>>  
>> +	if (desc->secondary_firmware_name) {
>> +		secondary_fw_name = desc->secondary_firmware_name;
>> +		ret = of_property_read_string_index(pdev->dev.of_node,
>> +						    "firmware-name", 2,
>> +						    &secondary_fw_name);
>> +		if (ret < 0 && ret != -EINVAL)
>> +			return ret;
>> +	}
>> +
>> +	if (desc->secondary_dtb_firmware_name) {
>> +		secondary_dtb_fw_name = desc->secondary_dtb_firmware_name;
>> +		ret = of_property_read_string_index(pdev->dev.of_node,
>> +						    "firmware-name", 3,
>> +						    &secondary_dtb_fw_name);
>> +		if (ret < 0 && ret != -EINVAL)
>> +			return ret;
>> +	}
>> +
>>  	if (desc->minidump_id)
>>  		ops = &qcom_pas_minidump_ops;
>>  
>> @@ -967,6 +1161,14 @@ static int qcom_pas_probe(struct platform_device *pdev)
>>  		pas->dtb_firmware_name = dtb_fw_name;
>>  		pas->dtb_pas_id = desc->dtb_pas_id;
>>  	}
>> +	if (secondary_fw_name) {
>> +		pas->secondary_firmware_name = secondary_fw_name;
>> +		pas->secondary_pas_id = desc->secondary_pas_id;
>> +	}
>> +	if (secondary_dtb_fw_name) {
>> +		pas->secondary_dtb_firmware_name = secondary_dtb_fw_name;
>> +		pas->secondary_dtb_pas_id = desc->secondary_dtb_pas_id;
>> +	}
>>  	platform_set_drvdata(pdev, pas);
>>  
>>  	ret = device_init_wakeup(pas->dev, true);
>> @@ -1022,6 +1224,10 @@ static int qcom_pas_probe(struct platform_device *pdev)
>>  	pas->pas_ctx->use_tzmem = desc->needs_tzmem || rproc->has_iommu;
>>  	if (pas->dtb_pas_id)
>>  		pas->dtb_pas_ctx->use_tzmem = desc->needs_tzmem || rproc->has_iommu;
>> +	if (pas->secondary_pas_id)
>> +		pas->secondary_pas_ctx->use_tzmem = desc->needs_tzmem || rproc->has_iommu;
>> +	if (pas->secondary_dtb_pas_id)
>> +		pas->secondary_dtb_pas_ctx->use_tzmem = desc->needs_tzmem || rproc->has_iommu;
>>  
>>  	if (desc->early_boot)
>>  		pas->rproc->state = RPROC_DETACHED;
>>
>> -- 
>> 2.34.1
>>
> 

-- 
Best Regards,
Anvesh

