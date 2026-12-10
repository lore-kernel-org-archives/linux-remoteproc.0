Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900701;
	b=R7hhNG1uDe4fqN/3vVnaY4nCgFkUA7LveYaaKxYt0vPa+hlhsWWzm7UFnKf854gTy2Av
	 Hx483/Mb1H5/UGQoVgWLgfNvs2p0HbAySQ5uqdZwoBKdADf9O5jha5xRiLKDx6JVWruAN
	 QHCKZWStnuzfjeeu2vQC5iwkeIeK/isFyOGln+8LHAltxxgxJTqyN9BUjLTR7nOMjHNLJ
	 T0nFba/3IAjlAG/rSxv8iQaKIUFv7e1MgYQ4tWh7POXPB1akODJhbiCyAjApGz3Ce3HFN
	 dxeLmCHp+S/576gV2oYspWbhrlu/qhmajw7H2dpaPnWh2mTuDEjAk0S5m/EH9BhOivA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900701;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xRt/OYAdTzCXj1iA8HDBZASKPI0OtYIPZnQQx46Wk4Y=;
	b=GCj3W1dfa7//IhKeX4qZyaFh2g/KtfRdeGlzX8TXoxBj9AS96AG8ZZL/Mgdr+InryBNd
	 J0GRUznbnWXIMpgNPlY3xLmcbr/u3wx6pBnTdUUNy3gior3WECXt0Rg84TY2U1sC21Wkm
	 gN2QxfUUmK6/HO7UksSLXtL43a+dtVIx0oMTa4sSdKvUkyYOLEJFHgp76StYymRbbbywP
	 x+LOr9zgjRX5Hur2YKjzQoWoe7JRIwhiu+gHN6Ncz9H0cf9y4XzBbSoteFyQoZfCDu4dK
	 VUPBPALEogHLzgVBjdJ+MROkVVAuKONNcJFRJxpCqejWj1X0yPQNAE6/PVPtxgnYn0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SCSmPr0O;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DzUxCBl1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40F50606A31A
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 11:05:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40F50606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SCSmPr0O;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DzUxCBl1
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAJHsE2667640
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 11:05:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xRt/OYAdTzCXj1iA8HDBZASKPI0OtYIPZnQQx46Wk4Y=; b=SCSmPr0OU8W4eJ7s
	eka7gEurZVkp9RPfeNb1a92V/xu78LF2khs5/I3LCkvpZsnIFE7pTI9IFV6UQh+2
	w9iATHYk1KARRLM4kZi1mUi4ceZrM/pWsyMlptzHTOx+zIBqgd1jSH1DZIRHgj/G
	XBKRW2WHIh/nFUa6op/OyvQZa+2MLgr1175a3d0/IKZ/VIvydVKeUBC7nhs6jPPY
	ffunL1A92kWndtYGR5jIzKQUyuMWUO7WMP/BLfzvPRv/B71UA6x36sD3kiuir24y
	DuSG3f4RPbVfF8AEnXJSt2lQg1iDiNUr9KATM5ApQgjnvkjh8EXmOKKXUHN/DM68
	p+ahEg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s04v6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 11:05:00 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b45655b428so2296156a91.0
        for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 03:05:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796900700; x=1797505500; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xRt/OYAdTzCXj1iA8HDBZASKPI0OtYIPZnQQx46Wk4Y=;
        b=DzUxCBl1F9i2U2Se48Hpcr0+XJuN/iiBA2Jjehao83LaywscqKr7MCSQWXVF5V3pmk
         VM797h95wLWIlSkQORw/rQ0DkPzKLgxIbetztrx+7NVjLc8GL537ozjRBl7eW1huK/tt
         yDw+fFdzF4fX0cJUdy8BurmgoObVN8MSbFwBnqzJ8PqpQs2TIs1T+aC+NCdywOhDKrWC
         QUBUr5nKP+bBG0lGNdSAvaDH/tlLpmktQiUZfKBKjpl1tt42JPkhGTU6gKCJTVJgq69s
         yEgDsaIgnVvsogU3eHCW8QZxFmQkZuHYE6EGlf6ibvJ8WAM9GfncwLKvCsi1OBXJgU5l
         4A2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900700; x=1797505500;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xRt/OYAdTzCXj1iA8HDBZASKPI0OtYIPZnQQx46Wk4Y=;
        b=sXzeNfXjfwZwHMipLs7TYuBJ2s7q9ruLWHXMWvYdrbUrCnVX1hhQIdEKim0dQMdl0f
         iJuYinMsyCdjVVefWW+47LGxZhIcw1+68ZnSEfW93RaRc45KWfL8L4pAqlfaGS96MQYk
         PsCKY07Q2gSDwDwl8UwvfXzpkQbSLzHozNLdLTwxiD+tbYM/2c+RD4vujBpgoWbYM3k5
         9JKvhdYnyeanD5oDo9i0ZcfISGLGh6qX2LODK9fG9RMdg9y3dCVds3ohJM5ODRPkvLF7
         7+bTPoW9HdsmucHqeqcSy1cQkbAIlgyr6v7jPbrNpo6/QHsnvWM23gtA7OrdIoeLnu+V
         Gh2A==
X-Forwarded-Encrypted: i=1; AL+hErH4wFsp6/lsVX8oRtdTeodxyEeUSmUhIBpXfMyDCKPsYL95s68JDJXyADO205V6JL1xX7RY+3hm2kZ3/VMxttFe@vger.kernel.org
X-Gm-Message-State: AB4q+uGSwUR+FSs90ToHgkPGb5J52WMctX510vzmsXUuUFgSNqu9QzLS
	6sFewSfO/m/m7kW5qKFtUN3L7TsiVLFi2t3APHbBNnyYXvXJrE2Ol8bcpIOpmFf5YbJD/69fm8B
	tUUiwib7o7mnwY0NTgGIp6jN25WfzEWRZxmjVPvEobN4joyRswyUOCjxw4JzO3Kbtu827cMdyQy
	s5SNPi
X-Gm-Gg: AZFdTZd0IsYs/MFqJ6sNt3MllNrdtq/4qteBXWHyasnZVQ8NpOnm19AHQUlLeaC+3hg
	Y3FRNo09PU9ECU+gUFgtcVSRuUE5jfBQr3/flZiOg58AxuMTfdwEOR6cK5x/u7Fw3MWWdF4uivi
	9fQY3aOj/o136VlCdSWhoLh+0kmUQnaWDY4En3yNgVdS2uyn5FJ1sT1J0KJ9ampOPlUMtZpX+M4
	apjVda86GLpy6mExfC4Ej1uOSF5FywAdotaLwpoJbbzzEgI7/9mLy400zL1ige/3bWWF3a8GvO9
	H1DGkG34ppsTisDRlICTAccSjJiAcLIKLy4po6B+0GhY3zAeFMihK3+aMHPBqSq3TmEYcoyVtUK
	JKyjvzTbojxHIVY5DK4dX2uWvyIa4Y2ZlbJuUfuGg53EMgEwmmjjTkBh/OLVFO+YtFpZNK1SK3g
	8dd1jl
X-Received: by 2002:a17:90b:5748:b0:3b0:9deb:d990 with SMTP id 98e67ed59e1d1-3b86f3b7214mr5158586a91.39.1796900699591;
        Thu, 10 Dec 2026 03:04:59 -0800 (PST)
X-Received: by 2002:a17:90b:5748:b0:3b0:9deb:d990 with SMTP id 98e67ed59e1d1-3b86f3b7214mr5158566a91.39.1796900699167;
        Thu, 10 Dec 2026 03:04:59 -0800 (PST)
Received: from [10.218.0.115] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f803978sm1852842a91.2.2026.12.10.03.04.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 03:04:58 -0800 (PST)
Message-ID: <de68fc46-de8d-4d02-8cf6-bc1e23f03cc3@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:34:54 +0530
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
Subject: Re: [PATCH v3] FROMLIST: remoteproc: qcom: Fix coredump segment
 addresses for relocatable firmware
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
References: <20261210-adsp_ss_dumps_parse-v3-1-bef12d250bf8@oss.qualcomm.com>
 <74cd36af-b763-4cab-99f7-39e59354ea8d@oss.qualcomm.com>
Content-Language: en-US
From: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
In-Reply-To: <74cd36af-b763-4cab-99f7-39e59354ea8d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX58WWrADkq8GI
 unqQVg0bVBNqRHiJ6Ukcf6r4xClE9PuEAKDLsMEKH7BRBUdus1b5rY8fd2qYBHcdfJ3JrP4uBQU
 6jpq1Q6avpgGdXn5gFC+HBUW4nNiLQcxb+cgndRfl8R/Rq1DjJun3z29hCvRCxW5ekySNYyQ/Gf
 5Ry5dwP8VKcbWmhWu/Zu5B1HkBIn3jiDAMeWAsVZxF0nNAkrFRVnh5yhXMjJUkB68CS2gFoNYvR
 gqgCUrQDpJaHOjoxXg/K5bElpuVbQ5YZYCOqj+1VfTFII9gLrdQyhCkKwg5IVeDydzO8X0ti+hx
 fdrJ6NhrnMCe2aUT8+K9FzJMQU6q8Kpx6Nt850w6P3DG0WR68cS+1O1QHihPeLDA/jASr536oyf
 NijO0ys+9uj1isBEPO51DI/W/oJ3D7QWqsfzZu+ARGJF+pa3auCA8yd9bGQ0ec0EK+anBTT1trR
 /l4Vb9ey3BHWjD2Y7tQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfXxSE00CyiEEGv
 5+ZYedQxNGyZRPa/a9h9d/pKqeUkFxWN8Ug/Q8YuNUSNAJ6x9bmXuZEIp25SAPOKVPlsEIkifx9
 MhIHvgfOGOaujNUzL6A1F96QBbFi8x8=
X-Proofpoint-ORIG-GUID: CF9gdjhfS1e3tk49QOiyX0WB96y7VbUu
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1a875c cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=UpfhAOlAg3WJzuFZFpgA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: CF9gdjhfS1e3tk49QOiyX0WB96y7VbUu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100043



On 12/10/2026 4:29 PM, Konrad Dybcio wrote:
> On 12/10/26 11:58 AM, Anurag Pateriya wrote:
>> For relocatable Qualcomm firmware images, the loader places the image at
>> a runtime physical address that may differ from the ELF-linked base.
>> Coredump segments are registered using ELF-linked addresses, which the
>> coredump framework writes verbatim into the output ELF's p_paddr and
>> p_vaddr fields.
>>
>> Debuggers rely on these fields to correlate segment data with symbols for
>> stack unwinding and variable inspection. With a relocated image the
>> coredump carries stale link-time addresses, making post-mortem analysis
>> produce wrong symbol lookups or fail entirely.
>>
>> Register each coredump segment at its actual runtime physical address.
>> Update da_to_va() in all affected drivers to match the new segment base.
>> Apply the same correction to the MSS driver, which open-codes the same
>> pattern independently.
>>
>> Fixes: dcb57ed43d9e ("remoteproc: qcom: Register segments for core dump")
>> Reviewed-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
>> Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
>> ---
>> Changes in v3:
>> - Fixed incorrect rebase of the earlier version.
> 
> The FROMLIST: prefix needs to go, too
> 
> Konrad

Thanks. I will send the same version with RESEND removing the FROMLIST.

Thanks,
Anurag

