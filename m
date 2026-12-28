Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798440761;
	b=O8uEQlavOeZgcFqvg1AgckPYv30wlyDOa46fmacjyWvEGkbkolk/WfPzUZikpJtNO7wX
	 9Xaz4Hh5EcNUlLjJEKBtIB39tAb7J5uvADKRpWm8mSQPs9R5bkC39mDU/kyJfdx6tNjGv
	 venJW1zJl73D4xphjRCLRbMDrkHZdPGUcKKNOyUfuTMI6QvbhG6uL/cP900PDdAsdlKK+
	 PXe/kCxVHZ79d6hzsHBnpsOXUxr1Je1nd80hjdmBkwPcFp4JrK3E0C4LxDJoGNss/4jr/
	 89twJasNXrr02fjyl/yNgjSk2YATIMOc80v2SWWk21yvrc6CvvOCynoe3xKQwmeylRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798440761;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5h2XH4Mjbl/5TSa8KkpwF9fIp/CCTPYsVBFT0I44u0I=;
	b=ALDiz+Ry02pPdC/IBrXf13CNNo7ciCHNFdWHebhjTJDgGahsIN7o93bfX1+vkILQpYVC
	 bXHLEafszVyT4ERrIwlR9OBFv7ep+1VyTOwElnSAHFAc3RETfuEz0ZLZB/zdJiuiBzC/8
	 9bIRU74orfw+r4FASxT9KprUpyB2ytWpb867zudXh7Bk6AcmJImwhgo8hmZnKyw9c3e2R
	 KCEF1ePjPreT8hWhpSIOaX8KhdUXsrVn2o1SAtq4pjWvRARcM/Oa4aEhd4AND6oSAc0aH
	 iquD1BWRrQ0zyjoZU4ZVa1aaRhWB6rJbCWbH/907xrbC3dByTxgIF3vswtkc0s63qiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y1rM15bc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eYoD9+v5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F364606A682
	for <linux-remoteproc@vger.kernel.org>; Mon, 28 Dec 2026 06:52:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F364606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y1rM15bc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eYoD9+v5
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3p5aC2712694
	for <linux-remoteproc@vger.kernel.org>; Mon, 28 Dec 2026 06:52:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5h2XH4Mjbl/5TSa8KkpwF9fIp/CCTPYsVBFT0I44u0I=; b=Y1rM15bcvDBx3HaL
	NTl6QS8gC7v2puC2YmVTjSWVmT/UVrGXXao53WnMY+spO715cbWuKcTDmBUAYlH9
	cklyADUoPwdrlhe5WYG2zPqlvUrsCf9Ro9hZga6Na/2r0PXMnqO5lr4B6taATCMt
	1Db44SIC4jNBeNrnj6V/j4KHRtm8QYclikZWCnEv1bE2yT9ANKHGKlQUucnIWlzG
	ySxP7plQ/GPH2UnUr/Ps4tRjJssFuwgEaoTeWo6NgXfd1qc65U4yFhNfLv5KV3hl
	1Ns2BgGMsjEqqQ8fNV6sluIR6pCSz3ZptzYBfdVS7JmqOSlKzH9Dx5F+/zgxI6ef
	TuG7XQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4hrmc5u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Mon, 28 Dec 2026 06:52:40 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b5e3b5daffso6710160b3a.2
        for <linux-remoteproc@vger.kernel.org>; Sun, 27 Dec 2026 22:52:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798440760; x=1799045560; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5h2XH4Mjbl/5TSa8KkpwF9fIp/CCTPYsVBFT0I44u0I=;
        b=eYoD9+v5pkuQe6ZfWdbCXQJ+ewdKXtqbkHwZhoQeiqJVNyXMjQKYIkU7GbuwbzedEV
         lsqlCKH4S9jvCG0I1oa+16C6cVaOx6ps9Azjq7rUI1N65KYE5ttudRKKlSSdpR1BGDI+
         I4iW1qE20jqbBcXGDNO8+KMhhQM0r5yKZl5/nz+hvh21fpEBJ6HwIMVPmcq9Vuy5Pu31
         +2yQdziffzPXnW5c5f3WeJ3NOJiJH87ssbIFTfxpz5dNq3B1BTE9zuHSGUqSKVDJilxI
         d0qhRT/HPnAla6Lw5nqvNo/t+6lAw3GQ0avWPYTKzHQ04jOnNlCDAqlovj4fQCRClkn1
         3rNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440760; x=1799045560;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5h2XH4Mjbl/5TSa8KkpwF9fIp/CCTPYsVBFT0I44u0I=;
        b=0zQ2nYH1ReRQe357loiAfaWVy5sBDAJ9ac4MbEwG9RizU/Gm1qqW/vBu0PqTcXmKv4
         1wxgA2YmFkahjcMK58A0Tgx95AUXz9m1FwHCr9Xm7o2VLgTjOr+iLQuBVM22DDkqH+/a
         gKpKRWV/lH/9n4Ra/uIiJO/Lk1u49UafY/MtghjG8KW6WkQdLU2Uo3/uG5NPeST/fHOY
         cNZd7/5F6iL2wKmis70LdFA9AusT5i1yl8cWptpCPFDTfA1+RcMw8CaZJrZpLmXqku1G
         9QoGTI25eJZqUsvbLOkJiNsg9T7bDRwzKVWF6UgGq/0u+kPH1OrF1hSRHj3TXt2vAfRx
         MsdA==
X-Forwarded-Encrypted: i=1; AL+hErFEFcBY//zWBTsHZYmkRH+LTEiWaLOVcTPPM5OH98Z9MWmLonAaaX094TwVkOke9Er5yWdNsS7fdjEpspcUWMEE@vger.kernel.org
X-Gm-Message-State: AB4q+uGdMp0Kg4VAIrT57X9Oody3FF2XagFsIAn1btSOw1kYblFqJSmy
	MMJ5LFBvYeHLND2YnNNecpwh9aTZ8nviPb8SwUdS6j5Ae3769QbIWhwJcCz1NuihaT1oikYf9Zq
	iP0wk5hg9QAoFlPKt4NtfPp4RjYI9Kt5LvgU70x6BDFlfWLstRyW2EHY3qzV8VqD33IoFd27d
X-Gm-Gg: AZFdTZd+D/4tKNgUFv/xhp6mQC7m59KdMPdAoMukmdkxDwV1tvgn2hejUw/miWi/69l
	bMiKZ9QLk97nMoKy+hGCcr3w/u9C9d9QbvzVOmrHIKEa60CrMFryLkXKzbyYK3sf+qd2yndGQTL
	M6h7HPmBiBE29bDehE/HYB4E2XOo317LY6KTtWP6W9xu3fo1oaulRsopT5sJlQ7DD0EXeJILRbu
	lh2iA+NyLYCotFiTx4S/z4mCyzNk1SRb0HqESJw3QPoCGty6QlL7MGhVvy5pfcCiqJKpVfCHJnP
	WsxJROoVd1AVeEHCNijtyIipHubKDvDrCpJ9PbR/luIdacrdAq87IkcECIbkMn9s3qbedid0tFS
	K2CePAmNQUEch7oA11EAvfbUjS1EQ+0gpVS+gZYiw70JVqTXAOtX2aO0gPyo47PFf4Sk13rz6ry
	kH0BKnkBzcDEbQ6dEGqC/kkK7p
X-Received: by 2002:a05:6a00:438c:b0:8e3:8df6:2d89 with SMTP id d2e1a72fcca58-8f274c0ebf2mr15143851b3a.7.1798440759626;
        Sun, 27 Dec 2026 22:52:39 -0800 (PST)
X-Received: by 2002:a05:6a00:438c:b0:8e3:8df6:2d89 with SMTP id d2e1a72fcca58-8f274c0ebf2mr15143839b3a.7.1798440759224;
        Sun, 27 Dec 2026 22:52:39 -0800 (PST)
Received: from [10.45.79.245] ([157.50.99.7])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626bab2sm19454022b3a.34.2026.12.27.22.52.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 22:52:38 -0800 (PST)
Message-ID: <af203717-0515-43ea-9f84-7beb87ae374a@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 12:22:19 +0530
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
Subject: Re: [PATCH] remoteproc: qcom_q6v5_mss: Release the QMP handle on
 probe failure
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, andersson@kernel.org,
        mathieu.poirier@linaro.org
Cc: sibi.sankar@oss.qualcomm.com, swboyd@chromium.org,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org
References: <20261211052810.4075264-1-gopikrishna.garmidi@oss.qualcomm.com>
 <8dde1f28-e4c0-4c96-9539-299eaa4faa26@oss.qualcomm.com>
Content-Language: en-US
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
In-Reply-To: <8dde1f28-e4c0-4c96-9539-299eaa4faa26@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=OfoNnRTY c=1 sm=1 tr=0 ts=6b320738 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=EBmT5ew/2D8jXQgs78x71Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=tZJhFJIqOQEmncRyCOUA:9
 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: rssz4INEHdX8ynLRlxhWjI4FoEdQWH-1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyNiBTYWx0ZWRfX+7ayp7WSFsxV
 mNCQDiojwVgly4S3Qhge8m9bLWiMUMWMfblQr2reulNKGiYn/Vb7LJeeEk8ofCmsSyk+1k8vqfX
 cSxNVp4f7TeKChr3mIMtP1JLZKWsvW8=
X-Proofpoint-ORIG-GUID: rssz4INEHdX8ynLRlxhWjI4FoEdQWH-1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyNiBTYWx0ZWRfX3gnxneUHNWl/
 tBtS+Ayk5B+ZyP5TtzrDjT8NV8tHxt+dfe4DchXc+5AUdXvNWWrHfLz1yZpDZEO/MD33FevLrAP
 g2tSKOImk/axnQLTzTHi3utrVw74fd6m3i2sUfXGhXad3eJG40OFNJYFwO/P/LEvGD1hfPIXTNG
 HmKKMYbWie8oS/7rgtn9Np5TwoF+6S9hWdxTcRLAas8q0wIil12jzU26NxbMQRcs3uoFReoPoL7
 98nLzzQiJVAYHUu+SBDOH2TpWYFjaX0GzN3IwwbZN9qPu5igC5ObmmLRd/O07bs7O+gBtP4clVQ
 JWthjjQAx8hK50V8n9HEk7REBE6/fvcU9SzZT/kfSraZmkVzpltnY5JPG5+5FG2y0po/LMmS4M4
 jLR/ZHke4pXU29wJTrXO+p54jsV/zh5ZXULQPlc13Bqc1hvJs5j0CSWfxj7oodDEt4arVI/7y7z
 y5EYbfw9pBLM/hp71YA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 impostorscore=0 spamscore=0 adultscore=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280026

On 12/16/2026 4:33 PM, Konrad Dybcio wrote:
> On 12/11/26 6:28 AM, Gopikrishna Garmidi wrote:
>> q6v5_probe() calls qcom_q6v5_init(), which takes a reference on the AOSS
>> QMP device with qmp_get(). The reference is dropped by
>> qcom_q6v5_deinit(), which only q6v5_remove() calls. If the sysmon
>> registration or rproc_add() fails later in probe, the error path removes
>> the subdevices but never calls qcom_q6v5_deinit(), so the QMP reference
>> leaks.
>>
>> Call qcom_q6v5_deinit() in the error path, after the subdevices are
>> removed. The earlier qcom_q6v5_init() failure jumps past it, as init
>> doesn't hold the reference when it fails.
> 
> Sashiko disagrees
> 
> https://sashiko.dev/#/patchset/20261211052810.4075264-1-gopikrishna.garmidi%40oss.qualcomm.com
> 

Thanks for pointing this out. Sashiko is right: qcom_q6v5_init() leaks
the QMP reference when devm_of_icc_get() fails, The leak is fixed
separately here:

https://lore.kernel.org/all/20261127064956.1950950-1-gopikrishna.garmidi@oss.qualcomm.com/

The change in this patch itself is still correct, since calling
qcom_q6v5_deinit() after a failed init would put the reference twice on
the load_state error path. I'll send a v2 with the commit message
reworded and no code changes.

> Konrad
