Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973209;
	b=uAysY8fQGSqLy/geUZ8hGZssy/LcKI3MT/CQm8hFSyS5VvMsZaBzpAAmH1g+jbQdv3M7
	 8FQ6MI4eE5QjeigFCTjoOsUdxKbPIV9Zs0VeV4Jdl7GxyClaPrcy0+WgSY52RuKBx5Xaz
	 xg1EMvK5r9HGG7pXjZ+eM7lTyzAhzEbJVyE1UWitNHiLa6R3AZO1semAqYmUcGcG7gsBU
	 ISWDYHUEcaUj90/fixvVqWSk/iTWn1OYSnS1vYv5yZfqeP1qclePZ3F13/dbg40vazFzc
	 RsKwq9efyGJK+sq+H+T/pfAcEejqREtNB1vc61pkTiAN9k3kTo7SV+HEptjs1SR/h0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973209;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VDH7HMIyZMIjKVZCG5S1ufUvv6xVJho88hu7kOWuW9U=;
	b=euugQ7z8HTWxYzgj6QyDc0nmKxdtVnQ00jB1DlvBiJHh4vM2qh+mwQrHl1RSPpBqnc4k
	 VDb5UA+eoHoOurcRyMeVIOxoTvcTjzNu7YLCpOjHCM5hDZhJDBQcyNo81GPST5ba2YoY1
	 4eyOXYs8Rt9p0SXI6BQ6RyL/N1YIZM5VkR/wZvRil+pUIVJDDX3cHuA235sv6EsHI2kHs
	 9wXDWfITv94q4zuPL+hoaOqx96VIXLNZB+QplfywanNkADrN1w3Vg9CtdM7Iia+AqMk6Z
	 pZZEYg1mV0+CL9qdb5v9STMYmOHuKE0N4uulgW8kWdYFC1Y8raXoQD0aoseIndOIBiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GQF9Xh9F;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N8Iw14VP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBB89606A325
	for <linux-remoteproc@vger.kernel.org>; Fri, 11 Dec 2026 07:13:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBB89606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GQF9Xh9F;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N8Iw14VP
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB6JKAs3924095
	for <linux-remoteproc@vger.kernel.org>; Fri, 11 Dec 2026 07:13:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VDH7HMIyZMIjKVZCG5S1ufUvv6xVJho88hu7kOWuW9U=; b=GQF9Xh9FvfcYTQc6
	WWbXB2AKpX3IhlAGZSY62PLJoEgWKQO9/fdg+XKr1zvP5hdbazkhffEyPzEzbEpM
	Ue/tjpypUr8t0R+QSwOhvJAUMZEh1TcuTlYn9ztO7NwOka0VwW7n1qmT1hcy8md4
	n5BRv09G8zXoxUMyM1flS4YrD8S/IdIMEcbW5JxvaS+O2oKGmBMVPOoFClNj6TGD
	7zHbnxvF1CcmPR73SSpGI2HqA41b9mPCCI5JoIjdisNixxqWN9Itv3wNz7pJ/PDL
	eg1VEehfiTEBh5k/V94daQoSuUdFyCAzosqddDY01VIdAKUt6Ebmoc75rJNQRKh9
	mT+aLg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt906j1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Fri, 11 Dec 2026 07:13:27 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e0e9e61bc9so454652b3a.1
        for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 23:13:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796973207; x=1797578007; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VDH7HMIyZMIjKVZCG5S1ufUvv6xVJho88hu7kOWuW9U=;
        b=N8Iw14VPhToPHxGm8UpmF6KWG2sW7/0mvTTM7T8QgyyL7HChaSSn9d2qjDOJqnaEBm
         rkIL+kItQDKFZgCyjhKfWKgYWJFac+WHeM3wiKf2MmBBG4NGVWkvR+I+n3V9NfxcZRQv
         vnTGVpmhwYUeC089jvKLkgSXanvwsAkFB350yxI2tpKob8HeoyFgv5lPjnDyiPkosW4V
         ex49Frx5q5IjB/81b5x3DhCXxya48hKTUf5H0bwPe7ODPxb5YBTK1LHFYIANyuZ7J4CH
         UUxnL9qBokt7k3IF5tYKFRGZaMPghG9+TGUf5J1WcZJWXhXqeF7iBajpgZS2UXKtrO+Y
         vdeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796973207; x=1797578007;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VDH7HMIyZMIjKVZCG5S1ufUvv6xVJho88hu7kOWuW9U=;
        b=CARfej3X4IxnVbPVMU0VnmkCoWTrymUxdnH3sp5LXCJihHG1VIJRmIHN2iF6aP5d+f
         rYL8MIKLauwFiV2NPEwXZJaHB2t4BanICYOESD6yk6KhCk/5SnZvoUT+88lZBNmYG0rB
         ed27+mSvX0WNO09zg8Xzb9DVFYM9nvitKatoGIZZAu/l0BYLiG0ad6dsbXvTwosxy2Dz
         f4lDv2vH2gH2NIfISuLIc6ZpbRFKWy3heg8eD+qy9TdQLccC6Q59mq5FzM9TqWaZ4cKV
         kEjkn/vFIikR4SizznPeKeC29i/i6mvY3/S/5tKHg3Xhrb2BX3wSPiwSX45/ccSeaP7z
         ZDUQ==
X-Forwarded-Encrypted: i=1; AL+hErFpPe3W/+HMq4as9NZtYHqjF2EtFwCsya+DBIF8v2z5j1NUfF6VvkiSMfyuihRgOsDaWY4TQgNj9vWeUgTXCOxv@vger.kernel.org
X-Gm-Message-State: AB4q+uFF0O3KwJtdaH8028FXXaxkmBKkxMB7iPBoNA/6q14XxM7yF3mW
	ucQh90yn4NAeRiXniinFYI1HMpSq9NravdVhsX/1b4hnreWr/wySdZ+VQAWYVPHiOH4/gyx9kWO
	G1rakMopEthsUKEBoTNlefc0CttL8PZRKho/aM4FzE8PABYrIypKXrLZqq3xpxYLxgEAHKBtx
X-Gm-Gg: AZFdTZfzPrq9RCmtMBL4oKmPbGpOvmDudifOlcwsFWXu5IrqJgVKxgy5l+96FPfuvRB
	izzuOZbllf4KU52YiqVfBPJU0xCFH+e9NSOtCeDK8CbSYCkDiFEfPQNyGg8GbBGzGwodG1v8tq/
	9WZYIRBuUjhNaOBVgRsUFCaa+1qiceJeOgtwn6h1IXlJy4DGL65oJtRAn+O0XXjdfzZ0Lr3wX8D
	8I3f6whij5BrZx1vZDBf2poMcWMvG9Y9OB8QqM5J9TCM16ncwyyGq/Q6z2p7EZ/MBAndOUlVGwt
	wWdATIWEkabQyFGDBzJ7pzlD4GA8X+T8ewLIk9gO6jO6HYD+TLPMDdoRXWT4l6a9KC5UZQxYT1G
	AcWeMvwxqsqB4gWYl+xS79PIHdCZxQl7q94npOr+zKB62IhgkIEYVepgM/SAAsnzJ9kuasyt4yw
	dgFrS34NgvZhYtlNr9O0hisyZ0LkW2++gYU6Bes927QOtL5hjZxsQAPHB64Z/nWA==
X-Received: by 2002:a17:90a:d60c:b0:3b8:adae:e1d0 with SMTP id 98e67ed59e1d1-3b8ba80a295mr1456999a91.24.1796973206216;
        Thu, 10 Dec 2026 23:13:26 -0800 (PST)
X-Received: by 2002:a17:90a:d60c:b0:3b8:adae:e1d0 with SMTP id 98e67ed59e1d1-3b8ba80a295mr1456967a91.24.1796973205656;
        Thu, 10 Dec 2026 23:13:25 -0800 (PST)
Received: from [10.149.107.227] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3cf6f5sm1099033a91.2.2026.12.10.23.13.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 23:13:25 -0800 (PST)
Message-ID: <b5feaa62-4679-46ce-912a-c09bfba02d06@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:43:19 +0530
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
Subject: Re: [PATCH v4 3/4] remoteproc: qcom: pas: Add coredump support for
 secondary processors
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
 <20261126-oob-support-glymur-v4-3-ad4ec5dd4b0a@oss.qualcomm.com>
 <20261209183844.wvms2kngmtcaca64@hu-mojha-hyd.qualcomm.com>
Content-Language: en-US
From: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
In-Reply-To: <20261209183844.wvms2kngmtcaca64@hu-mojha-hyd.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyOCBTYWx0ZWRfXweqg2RuWpnzw
 ppt9t7JD4fppb86L8BLlGD7BNSrBBv2DRHtCrf+PA8X+QHfsDhiYtAyFde643JbIWOcdLfYrq6J
 SR63KuB0jIaMhVNobZbbbu+7f7wu5SI=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1ba297 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=pyIlvafRIhIPxStTWMYA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-GUID: -I2TWB3phigC3-9rpmTI3Uw-OXIeM3XG
X-Proofpoint-ORIG-GUID: -I2TWB3phigC3-9rpmTI3Uw-OXIeM3XG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyOCBTYWx0ZWRfX5oK+ra2GG9QI
 zI0jx+mshsoXGO6ZxmkGMIYbDZx6T7hpzJ64/ICClbIi4svnGsJjLOw4+McOV0frKyFXgIAXU05
 X6xK4c8ejRTNYosg7NozqF2XK+6hPRhW33zpMhCcFfz7sxAakKDUSBRjVhaGYfku3KL/Uw22IMO
 I6pehJGqsgIQGdJfOCp3V/nZeKh5BZ9ff8mpQAGXGQcBvXpvd9LD8ToZKLQh7sAqn9KFF/yZ+wG
 nnBHkJluE7jgUghdnzXBlq5vo18wClrvxM+4p40pgICTFLNLiM7vQ4mb/Ms+WzvFsqk1PjVGuUn
 XLz7mj4/hzsuWR72eD+0pKRcTx6LRRQbzkOiA5pktq6/c2pRJdwuG2KQVygf/ECRPfEbuH4W8zb
 AwP3vHFgleKM4dBK3jwSDSSaC9uNV34WRUm8vIjhnym9o1Bv7+J/I0fRxhHzvYX9MTn1L4k0JuL
 GPShGM3YdrD9a397MDQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110028



On 12/10/2026 12:08 AM, Mukesh Ojha wrote:
> On Thu, Nov 26, 2026 at 12:43:56PM +0530, Anvesh Jain P wrote:
>> Add coredump support for PAS remoteproc instances with a secondary
>> processor by registering dump segments for both PAS firmware images and
>> temporarily mapping their carveouts during collection. This is for debug
>> dump collection and does not provide operational device recovery.
>>
>> Signed-off-by: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
>> ---
>>  drivers/remoteproc/qcom_q6v5_pas.c | 81 +++++++++++++++++++++++++++++++++++---
>>  1 file changed, 75 insertions(+), 6 deletions(-)
>>
>> diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
>> index 1e51371e445f..1e55b00357c8 100644
>> --- a/drivers/remoteproc/qcom_q6v5_pas.c
>> +++ b/drivers/remoteproc/qcom_q6v5_pas.c
>> @@ -138,6 +138,7 @@ struct qcom_pas {
>>  	phys_addr_t region_assign_phys[MAX_ASSIGN_COUNT];
>>  
>>  	void __iomem *mem_region;
>> +	void __iomem *secondary_mem_region;
>>  
>>  	size_t mem_size;
>>  	size_t dtb_mem_size;
>> @@ -185,6 +186,11 @@ static void qcom_pas_segment_dump(struct rproc *rproc,
>>  	memcpy_fromio(dest, pas->mem_region + total_offset, size);
>>  }
>>  
>> +static bool qcom_pas_has_secondary(const struct qcom_pas *pas)
>> +{
>> +	return pas->secondary_pas_id && pas->secondary_dtb_pas_id;
>> +}
>> +
>>  static void qcom_pas_minidump(struct rproc *rproc)
>>  {
>>  	struct qcom_pas *pas = rproc->priv;
>> @@ -611,21 +617,44 @@ static int qcom_pas_stop(struct rproc *rproc)
>>  static void *qcom_pas_da_to_va(struct rproc *rproc, u64 da, size_t len, bool *is_iomem)
>>  {
>>  	struct qcom_pas *pas = rproc->priv;
>> -	int offset;
>> +	phys_addr_t base;
>> +	void __iomem *region;
>> +
>> +	if (da >= pas->mem_reloc && len <= pas->mem_size &&
>> +	    da - pas->mem_reloc <= pas->mem_size - len) {
>> +		base = pas->mem_reloc;
>> +		region = pas->mem_region;
>> +	} else if (da >= pas->mem_phys && len <= pas->mem_size &&
>> +		   da - pas->mem_phys <= pas->mem_size - len) {
>> +		base = pas->mem_phys;
>> +		region = pas->mem_region;
>> +	} else if (da >= pas->secondary_mem_reloc &&
>> +		   len <= pas->secondary_mem_size &&
>> +		   da - pas->secondary_mem_reloc <= pas->secondary_mem_size - len) {
>> +		base = pas->secondary_mem_reloc;
>> +		region = pas->secondary_mem_region;
>> +	} else if (da >= pas->secondary_mem_phys &&
>> +		   len <= pas->secondary_mem_size &&
>> +		   da - pas->secondary_mem_phys <= pas->secondary_mem_size - len) {
>> +		base = pas->secondary_mem_phys;
>> +		region = pas->secondary_mem_region;
>> +	} else {
>> +		return NULL;
>> +	}
>>  
>> -	offset = da - pas->mem_reloc;
>> -	if (offset < 0 || offset + len > pas->mem_size)
> 
> 
> I would have preferred the older way of checking via offset.
> 
> You may need a secondary_pas_id check before doing the range check
> for secondary memory range check.
> 
> 
>

Ack, I will use offset-based range checks and check secondary_pas_id
before checking the secondary ranges.

>> +	if (!region)
>>  		return NULL;
>>  
>>  	if (is_iomem)
>>  		*is_iomem = true;
>>  
>> -	return (__force void *)pas->mem_region + offset;
>> +	return (__force void *)region + (da - base);
>>  }
>>  
>>  static int qcom_pas_parse_firmware(struct rproc *rproc, const struct firmware *fw)
>>  {
>>  	struct qcom_pas *pas = rproc->priv;
>> +	const struct firmware *secondary_fw;
>>  	struct resource_table *table = NULL;
>>  	size_t output_rt_size;
>>  	void *output_rt;
>> @@ -635,7 +664,25 @@ static int qcom_pas_parse_firmware(struct rproc *rproc, const struct firmware *f
>>  	ret = qcom_register_dump_segments(rproc, fw);
>>  	if (ret) {
>>  		dev_err(pas->dev, "Error in registering dump segments\n");
>> -		return ret;
>> +		goto cleanup_dump_segments;
>> +	}
>> +
>> +	if (pas->secondary_pas_id) {
>> +		ret = request_firmware(&secondary_fw,
>> +				       pas->secondary_firmware_name, pas->dev);
>> +		if (ret) {
>> +			dev_err(pas->dev, "failed to request secondary firmware: %d\n",
>> +				ret);
>> +			goto cleanup_dump_segments;
>> +		}
>> +
>> +		ret = qcom_register_dump_segments(rproc, secondary_fw);
>> +		release_firmware(secondary_fw);
>> +		if (ret) {
>> +			dev_err(pas->dev,
>> +				"failed to register secondary dump segments: %d\n", ret);
>> +			goto cleanup_dump_segments;
>> +		}
>>  	}
>>  
>>  	if (!rproc->has_iommu)
>> @@ -667,7 +714,7 @@ static int qcom_pas_parse_firmware(struct rproc *rproc, const struct firmware *f
>>  	ret = IS_ERR(output_rt) ? PTR_ERR(output_rt) : 0;
>>  	if (ret) {
>>  		dev_err(pas->dev, "Error in getting resource table: %d\n", ret);
>> -		return ret;
>> +		goto cleanup_dump_segments;
>>  	}
>>  
>>  	kfree(rproc->cached_table);
>> @@ -676,6 +723,11 @@ static int qcom_pas_parse_firmware(struct rproc *rproc, const struct firmware *f
>>  	rproc->table_sz = output_rt_size;
>>  
>>  	return ret;
>> +
>> +cleanup_dump_segments:
>> +	/* rproc_fw_boot() skips resource cleanup when firmware parsing fails. */
>> +	rproc_coredump_cleanup(rproc);
>> +	return ret;
>>  }
>>  
>>  static unsigned long qcom_pas_panic(struct rproc *rproc)
>> @@ -748,11 +800,27 @@ static void qcom_pas_coredump(struct rproc *rproc)
>>  {
>>  	struct qcom_pas *pas = rproc->priv;
>>  
>> +	if (list_empty(&rproc->dump_segments))
>> +		return;
>> +
>>  	pas->mem_region = qcom_pas_ctx_map(pas->pas_ctx);
>>  	if (!pas->mem_region)
>>  		return;
>>  
>> +	if (qcom_pas_has_secondary(pas) && !pas->secondary_mem_region) {
>> +		pas->secondary_mem_region =
>> +			qcom_pas_ctx_map(pas->secondary_pas_ctx);
> 
> nit: wrap this in previous line..
> 
>> +		if (!pas->secondary_mem_region)
>> +			dev_err(pas->dev, "unable to map secondary memory for coredump\n");
> 
> this is redundant.
>

Ack,  will change this accordingly.

> 
>> +	}
>> +
>>  	rproc_coredump(rproc);
>> +
>> +	if (pas->secondary_mem_region) {
>> +		iounmap(pas->secondary_mem_region);
>> +		pas->secondary_mem_region = NULL;
>> +	}
>> +
>>  	iounmap(pas->mem_region);
>>  	pas->mem_region = NULL;
>>  }
>> @@ -1276,6 +1344,7 @@ static void qcom_pas_remove(struct platform_device *pdev)
>>  		of_platform_device_destroy(&pas->bam_dmux->dev, NULL);
>>  
>>  	rproc_del(pas->rproc);
>> +	rproc_coredump_cleanup(pas->rproc);
>>  
>>  	if (pas->tmd_inst)
>>  		qmi_tmd_exit(pas->tmd_inst);
>>
>> -- 
>> 2.34.1
>>
> 

-- 
Best Regards,
Anvesh

