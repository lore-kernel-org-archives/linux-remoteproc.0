Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896306;
	b=O4fj0wwhzvIBHl/ys8j9KouANijiIFczt4Kz3CTREDq5/NafcermQSvbROjqc5ig8f3B
	 JWEVO+kHQHOSbogPGSklUYmGepygcmahbr7kSavEfiOsBVuHRIFzbMHoNKhtayE131eUc
	 fdyhAThl0F9RG3+sN0G6yO7BCOGZVsGS+8FB6/s2UrT3NLBPQhEqK1k7vzOJHVJ5hZSbE
	 QU93/bgy7H/Y6i7Wt+r21zPoXAWRfhe5wQNGG4X5uy5d14d1qnz2pCH4kYyWu1fG2oor5
	 O9EYOUItpsP31rDV0kz7cvAK7qbylwdOQTK0bVwS1Yb6VzIUt5hfJqUqGoIndUJGsgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896306;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZEFHtCCfaRGfjCz7RlP1u4qKnSaxOZ7ONhQ0qRQvyrE=;
	b=xIGQmp1OBPx98nnvomE/K4YiZsiQeN+kiLg1QDggHeOb7oecwEpHaHEqyiP6mXhMg6PZ
	 2Njzk3SGA06oUaBSDMNJBmCpWjXuE4g36/nB1SVInEvQ27uXLWbs3Ex/eDIzWbBpE2Bgn
	 bk3pVtAA96QkFGJV3JrQ42HJ/+Ckk4koS03KyreXKQbhEAVuOHTMXhClX1wn0Um7KIUXL
	 /uoHrLMZjyhDyWrtcOxld9RbldG6b/45oNLSZSpfqtfjFC5gRml34OQ9nZpIGU8GPEyVn
	 gnAEGOtKcbeuleSKW7c8Ytmy+iBkAGP1CIvGX3j6K9nF/9gbWq8fvHYUs483FTEwg5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P90NATzn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gxNy1AKW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7508D606A335
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 09:51:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7508D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P90NATzn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gxNy1AKW
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA4S1oN2398154
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 09:51:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZEFHtCCfaRGfjCz7RlP1u4qKnSaxOZ7ONhQ0qRQvyrE=; b=P90NATznESWMIWc4
	g0SRIlLW8I1L0lLiv41krx/gOrKhcrjiN41Yo96sghugFT6K/RbnhcISkPDGeGRe
	xCdOKIHFK7VoAcKcuwJOlFWvenO7wJl//xPFeniTKd07N3aRxx9Y/iWEb1XztTdU
	KgH1C3r9MWplgJ0V8JSZFpcHzJSdCykSQvRPIbRSm+XglVrt+RPDmS9VNC4yYpkW
	4DxtWiHUn/y9L0Azxx3NbrtS2GWzUgYU/Baf5i493h0vJ/ec76IlUvL4vHZrpPrg
	NYRWbnVfujqhNZMClfRKDyaoh89u/eZ1TB0r1RnOUjuaAuF8SMvN8Zizoz4Qvg+6
	guV0Fg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfn2n947t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 09:51:45 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f17334f36fso19718025ad.3
        for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 01:51:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796896305; x=1797501105; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZEFHtCCfaRGfjCz7RlP1u4qKnSaxOZ7ONhQ0qRQvyrE=;
        b=gxNy1AKWv87Lk4E2mEsL2GYfzbB/DKruTs+ajA0T+hq5ripGUCGTo0TetVpz8VoOKs
         s2felMszZbG4fwq8ADZjwqxmgatlPF2c67kPfV2+Gx5CRjAIKF0PGSRF2MwTYNR+7M50
         VJ4iEMtjOE21GtRfz2G1GDxiir+PRnnZZGSBwOrSDp2e/pEgssMmYyY/IaqM4N8+ispP
         uVuAoVSUIzw+YhqwnhKwDWCgjKzuPuqn73CavBXouoayC8nukJQVpOddKxgPblpw0pHA
         CRzqrRsEfUe6dOTFnqUcSHy9ROOSZ+rBS+LCLS3aP23zyJjDCOIVDHxrZOzRQX1miZl1
         o6Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796896305; x=1797501105;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZEFHtCCfaRGfjCz7RlP1u4qKnSaxOZ7ONhQ0qRQvyrE=;
        b=YuabHHsVIMTR9G86rELAQ7GASwVqiPkR6rCXZbC1XqHPVr9DPOjzF5suuSc6eW6m3b
         noxkFjc7zhcHv6xDx9ltyOBNYzwqHa2fSlBduakOO9wnbrbgFEn0PmSvZiBjCJDpsQzB
         byrNC5jAe+IVNAWOdyyj+CrbDtJK3ORU18sj1R2JmTlPwahaYvgIPXW2FRwv3ndt5u2z
         GE7qZOYGku3PmpQzrubIkCqZ1PPHbyOv3V6tuX8LulnX8sStRdvc311JiisLHbQrYRJT
         IzemIh4dQOJ2wu3QcMmmPtoRoZ0BEkCD8GnIspY3InF1autVy4E+St9eqIZIlcfsIAL9
         6eaQ==
X-Forwarded-Encrypted: i=1; AL+hErFwdjtCVjcfTiD7rUfmt9b5wRT7iYdi+wx52+W4L/gT9Ogjx3ByClNU1yRzP5ftHUUJfk3a+NBKOygN4Kezf3RH@vger.kernel.org
X-Gm-Message-State: AB4q+uGsEmE4jr4gKC4vHNcS+g8eajyJ5FsJIBAO/tSf6bPMiK+mjAUe
	RUuY3IzSmmd4KPq00QNQjH07jKywN1/lSOmqpbzdRcJM8hDvzMJBTr0HIo1OigLSs/6I8mYxLyb
	YHDWkEntW1kt+sOaBrhTfcUCuLxPFkXvijPwyW112Q0zWoWUN/olDJRfin5wCGuH6bpVlkm4/
X-Gm-Gg: AZFdTZcBspwiHfjipMLLjX7PhaSesp2ai9p78L1aFD/4RKVqoTgNQie+0NueForLYok
	t/qSGM2uf68auhJ8cQG+ECl6ztHfwAJAWeVDCAX4Jc8IrhK3AgDh50trrG2lwKUk/L2c4pnSM0b
	ad4XL8vylx2NBvCgbKJHHeOEXD4J5HGI8lkiYSrJAGEERdIRUuUOFzXRdm3DfKdaHcpRFxHsMYZ
	OiYmph/1mAEZSPLftCEtPtXiwL787ZXAPMFb8Qz4BZZp1KcU+J6MdX9ogfTjIOB0OmCb3IyYT8h
	JoL72CiO5CeP77uOOIRXlofmVrOtaLAaGX1EzDVhHll5t/mQf6CW9g0+OzqiK886mH0dfKW4QXT
	f+v2ffZtGFANjOiP6AipWDr6EUu33fICK0u3eKXSWhySrJg6gEjJJkC8tM0PBXGxAbc0R6ZlT3e
	6DZfdSBg==
X-Received: by 2002:a17:902:d48f:b0:2e9:7dda:bfc7 with SMTP id d9443c01a7336-2f42c5758dfmr53203685ad.66.1796896304930;
        Thu, 10 Dec 2026 01:51:44 -0800 (PST)
X-Received: by 2002:a17:902:d48f:b0:2e9:7dda:bfc7 with SMTP id d9443c01a7336-2f42c5758dfmr53203475ad.66.1796896304446;
        Thu, 10 Dec 2026 01:51:44 -0800 (PST)
Received: from [10.218.0.115] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4720c31e0sm2415ad.32.2026.12.10.01.51.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 01:51:43 -0800 (PST)
Message-ID: <ea787a85-61aa-4921-827b-4eade221b276@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 15:21:40 +0530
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
Subject: Re: [PATCH] remoteproc: qcom: Fix coredump segment addresses for
 relocatable firmware
To: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org
References: <20261209-adsp_ss_dumps_parse-v1-1-b8025d44d9e7@oss.qualcomm.com>
 <20261209174313.77roepickpijc2xf@hu-mojha-hyd.qualcomm.com>
Content-Language: en-US
From: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
In-Reply-To: <20261209174313.77roepickpijc2xf@hu-mojha-hyd.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzOSBTYWx0ZWRfXxi3TV7j0A9gt
 dwE+n2Syw5nePZhPhYy3RblN8wOHo90riT8A40x+8az0M0HrqruN3DQ0F7cZRGlLjbdxHXhpsZ6
 G0q32plL7wu66R96kAm60RdB1ALOTfs/EW81zMisXWcGxRlIXAf488aFGLV4lIlVMTiRveRWy1v
 kl9aZlSDAn9W4ultatUXL2Ilx3IIsxpPWo3xsAMBhV+y4SJ5qL+g76JlT+zksRicPUcuXiJQbOv
 CtZTMjNmV55yJRfkLDAgJ0kT78IGfkM2pvA/1eKkS1JfODcS3F1+DMMzXUimYAbCLNSHruUa96M
 QSy9vBL0aN96EXFfKLZOux2L0bN34UXvyz7e3stKiLrNTu4JjtAaUGbaIbo/nLDqtueoJ1a68C4
 1in7HNFfcXpQoAdD+2yXSCmOFvbPIEuyvoTPQnWaNRPQMGy05R2SKIjjHSmYFR8EyVKasfrJF9r
 4/zeyr0OA3fjarCVV/w==
X-Proofpoint-ORIG-GUID: Dl9kAF9oG5tJ9hoMw5YqBRFN-4nL6dlS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzOSBTYWx0ZWRfX3MGQMOrCFQJ/
 r2FQ1XM//+1zyte6NkOCa5lqFSr095tCxI5+HZm4c9Vfzg27tqc6cdD0DQQg9aRsiJAoQQ/gYBt
 bJaU3U2fx8M9Ejs9sKWi2KeOJVu0cDc=
X-Authority-Analysis: v=2.4 cv=dd4VTnXe c=1 sm=1 tr=0 ts=6b1a7631 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=Eoy0cQ5HhthC89zX3HUA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: Dl9kAF9oG5tJ9hoMw5YqBRFN-4nL6dlS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100039



On 12/9/2026 11:13 PM, Mukesh Ojha wrote:
> On Wed, Dec 09, 2026 at 06:11:16PM +0530, Anurag Pateriya wrote:
>> For relocatable Qualcomm remoteproc firmware, the ELF program headers
>> carry link-time p_paddr values that only have meaning relative to each
>> other; the loader places the image at the carveout base (mem_phys) and
>> each segment at mem_phys + (p_paddr - min_p_paddr).
>>
>> qcom_register_dump_segments() currently registers the raw p_paddr as
>> the coredump segment device address. The coredump core writes
>> segment->da into the p_paddr and p_vaddr fields of the generated ELF,
>> so when the carveout base differs from the link address, the dump
>> carries stale link-time addresses instead of the runtime physical ones.
>> Tools that map the dump onto physical memory then see every segment
>> shifted by a constant offset.
>>
>> Pass the carveout base to qcom_register_dump_segments() and register
>> segments at their runtime physical address, da = mem_phys + (p_paddr -
>> min_p_paddr), when any loadable segment has QCOM_MDT_RELOCATABLE set,
>> mirroring __qcom_mdt_load(). Otherwise keep da = p_paddr. Since
>> segments are now registered relative to mem_phys, change the da_to_va()
>> callbacks to subtract mem_phys rather than mem_reloc so that segment
>> contents are still read from the right place. da_to_va() therefore now
>> takes runtime physical addresses; the resource table is parsed straight
>> from the firmware image and does not go through it.
>>
>> For non-relocatable images mem_phys equals the ELF base, so there is no
>> functional change.
>>
>> The wcnss and wcss drivers used qcom_register_dump_segments() directly
>> as .parse_fw, so add small wrappers to supply mem_phys. Apply the same
>> fix to the open-coded equivalent in qcom_q6v5_mss.c, using mpss_phys.
> 
> 
> Too much verbose..
> 
> Can you please reword this commit message as and fixes tag as
> well
> 
> ""
>      For relocatable Qualcomm firmware images, the loader places the image at
>      a runtime physical address that may differ from the ELF-linked base.
>      Coredump segments are registered using ELF-linked addresses, which the
>      coredump framework writes verbatim into the output ELF's p_paddr and
>      p_vaddr fields.
> 
>      Debuggers rely on these fields to correlate segment data with symbols for
>      stack unwinding and variable inspection. With a relocated image the
>      coredump carries stale link-time addresses, making post-mortem analysis
>      produce wrong symbol lookups or fail entirely.
> 
>      Register each coredump segment at its actual runtime physical address.
>      Update da_to_va() in all affected drivers to match the new segment base.
>      Apply the same correction to the MSS driver, which open-codes the same
>      pattern independently.
> 
>      Fixes: dcb57ed43d9e ("remoteproc: qcom: Register segments for core dump")
> 
> ""
>>
> 
> 
> 
>> Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
>> ---
>>   drivers/remoteproc/qcom_common.c    | 44 +++++++++++++++++++++++++++++++++----
>>   drivers/remoteproc/qcom_common.h    |  3 ++-
>>   drivers/remoteproc/qcom_q6v5_adsp.c |  4 ++--
>>   drivers/remoteproc/qcom_q6v5_mss.c  | 23 +++++++++++++++++--
>>   drivers/remoteproc/qcom_q6v5_pas.c  |  4 ++--
>>   drivers/remoteproc/qcom_q6v5_wcss.c | 12 ++++++++--
>>   drivers/remoteproc/qcom_wcnss.c     | 12 ++++++++--
>>   7 files changed, 87 insertions(+), 15 deletions(-)
>>
>> diff --git a/drivers/remoteproc/qcom_common.c b/drivers/remoteproc/qcom_common.c
>> index 5294e327f158..eb387b9a808e 100644
>> --- a/drivers/remoteproc/qcom_common.c
>> +++ b/drivers/remoteproc/qcom_common.c
>> @@ -287,17 +287,32 @@ EXPORT_SYMBOL_GPL(qcom_remove_glink_subdev);
>>    * qcom_register_dump_segments() - register segments for coredump
>>    * @rproc:	remoteproc handle
>>    * @fw:		firmware header
>> + * @mem_phys:	physical base address of the firmware memory region
>>    *
>> - * Register all segments of the ELF in the remoteproc coredump segment list
>> + * Register all loadable ELF segments in the remoteproc coredump list.
>> + *
>> + * For relocatable images the ELF p_paddr values are link-time placeholders
>> + * that only carry meaning relative to each other; the firmware is placed at
>> + * mem_phys and each segment's actual physical address is computed as
>> + * mem_phys + (p_paddr - min_p_paddr).  Using the linked addresses directly
>> + * would produce a coredump ELF whose p_paddr/p_vaddr fields do not match the
>> + * runtime layout, causing debuggers to map symbols at wrong addresses.
>> + *
>> + * For non-relocatable images mem_phys equals the ELF base, so p_paddr is
>> + * already the runtime address and no adjustment is needed.
> 
> This is not required. Code is self-explanatory.
> 
> with the above nit and commit change rewording change..
> 
> Reviewed-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
> 
Sure. will update in next version.

Thanks,
Anurag
