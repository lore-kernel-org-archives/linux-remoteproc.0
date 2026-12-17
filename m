Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506540;
	b=urhe08iFY16jOBmB4ZHKYRPWHp0WtwsG9G4wuBwG61jIT95z9gWQUcHbRR25E5lgD2hO
	 Ql9cYihsmrmTZuWQxzkJsjzyLBFQEQmBv/8aR5KHibrRPdvk/krSQ6E0/Smjg3bDEbKvu
	 DQ94VzD4x4E/9xA/9tNdNDjfSmFdzEed6F3KgQ1XyLCvj1wFlxKf/FoLrs4yYQGY8lIMK
	 lDuPerZT9kU1+5liFvt65Y/AOCz9P7qRERevEmDGrU9ZGYGgNnkfCfze46jXTQUmW8qLr
	 +5j8Bia+ZnAmFqJgIhxuuIY9FdaG8gXStMQQjJc9wqOj3KDr7rivyiNnWqDRyOci6RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506540;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ruc5FMbNT4t01bNGWVIXSBWlVbzxNBgiIVnKFCqWXdQ=;
	b=W0xjde4Z4g/JFuql1w7puu5Tu7zcFrAbvhALnETtjinWR3wDFrLve5bXG8hzD4KtYs2t
	 er2vEuQo62SlkJxxmnEmQY3NyZBzY5A1uKgwTSzORy6ln2rz8Ys/pvqVGhGnVobHVUM7T
	 rEpk+uPg9zGWDF+HfwUSIjnVguPvEkRAvzAjbBAwqFR30DO+S/PALdYHw8BxLtrvHECdO
	 /32wQ0uX+kS57WC09iY3xtvxW9Nc/9TSGHxa851kJpw3NDTrboI4N8JVUjLtZDgZZzNLv
	 NdRdSeR1dq9M3iR4ILveRUhHaSv3mFFfQkAj/5QEmvY62RWy5zj58TXUSh+5WJKXC9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="BiXF//Yg";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EduXaqB2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E226606A329
	for <linux-remoteproc@vger.kernel.org>; Thu, 17 Dec 2026 11:22:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E226606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BiXF//Yg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EduXaqB2
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBBRtk358941
	for <linux-remoteproc@vger.kernel.org>; Thu, 17 Dec 2026 11:22:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ruc5FMbNT4t01bNGWVIXSBWlVbzxNBgiIVnKFCqWXdQ=; b=BiXF//YgCtQ21XBv
	hUPaf9NeftAodTmfzuE1xJflEWPZZi2MVOcgcyAMc4wBPVF7+HwLA0/rfy4w0erW
	NoSfNbJSK5XKQfNiCxhW3E+I3e/DMUfV5aBqNHJ86bn6MJR+kP44Ls0CA+/Ng0LJ
	Lp3qGpGT1bBQ44sZw/wwRjqBplVkj5LKl7cJhHOlO1yOVe8hEwCxmY++OvaBP78Y
	3CK1BwC3pQ7gQyDnw2xDEPJKPBr8fuTFv0VTk6MkYugFQf9qL1T5Db7P+ColYpm4
	NTAHpsWiocfZkGtt+GwCtzxvxCBnhQOmuxDOaXvYbLwhF08j7qR2e5gRjm61lR3F
	BzGHpA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdunr6wy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Thu, 17 Dec 2026 11:22:19 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b94b4d05a7so533388a91.1
        for <linux-remoteproc@vger.kernel.org>; Thu, 17 Dec 2026 03:22:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797506538; x=1798111338; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ruc5FMbNT4t01bNGWVIXSBWlVbzxNBgiIVnKFCqWXdQ=;
        b=EduXaqB2Y2CzHNiS4hYFVx7Nz/82k7VAjJFGi5UlLtj5SRtZSbv5FXHfY/ZM53oGro
         4nOeOeXjKsg5jq+ZkR1aEI3Da9kZA65BYnw3vCx/RJh6Qf5UO8YhmakLhAMDAN7h1DNV
         89iBxW52GO1qUHEk1wplf4Nmz1lO6jMO+SDdg1kdxwZqGFUla1ZLYnnd45RcZ0/lTN+5
         J4JOxzvaAswgKn/uP2TgVWv8qFsVE2fH0wmfbN8L6fddO9qbF44HXUr/Z5foH/VyM4X8
         haFPhyBCruZZg8JLtTq3mCIRHMudtJVb1S4P4XgPd480Ny6GeC7qTeXvk/Sx+/qmyyb8
         KaXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506538; x=1798111338;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ruc5FMbNT4t01bNGWVIXSBWlVbzxNBgiIVnKFCqWXdQ=;
        b=dm2MSZlwS1fmG8GlncDkQFiEL6y+JMJi6tAO21cr8g6qXXMTEHfU/Y+wAaQ3aCIeF5
         ythRoll51oMIu4+y0Yq7STNSpe1tQjO9Md9ppfE2YWL+JYy42ThG3Cjz/kOwdoQsGU3V
         tpICHSx0A5Mk180AU7QX51n9Twh4WfjMm4kmG3nijXfpeN6L9aMltSinyVPw2TPRdWgw
         X2/mWruosjI1BI6mQNCetNrn+eYKcKMevNyFXx9rSwL/AT0POlid0VS3YgccXgmWo7mu
         6mZRlwqlJYF3PRcTLgzGxiPqZlwK/+lhDgtGmBu9GYclxiiS74RAQhgPJTK02ptadyub
         HqUw==
X-Forwarded-Encrypted: i=1; AL+hErENsS8rQ/KUGKXC7h+TRMQVDYlCcUB18EcLxDr1KTIQYGKbMgqLifZB7M66fwip0PBmw1a2MY/Drpv2tbwR2cXf@vger.kernel.org
X-Gm-Message-State: AB4q+uFtBbAs/SZuZ21aOpqxNsTwz3hW+abb+FjNvxtew1Twb7LcAoKb
	ZvXtfuW7POwWXtajilWuzV4JWcVuFIEuLKyy64wstvlEX+BbHG2HvZ9ITu/lSfECTtri27maahQ
	VQJ5PNkKYphSPkDGT87ozO/DvVH2wSHWd2rwusRSvlHBPQsgoJVHGdM2BvaAVEiaOGlcbD+5N
X-Gm-Gg: AZFdTZcL8LHoB4qXyN0Jd8CQrh/VvwCZsIiRvaU88Ko1b6jhI1QcnOEeIi/7qa/Ddq4
	g3cflLBQ8MCgT3k2aXVnPHKJYWXSHNzRgX+zJ4VJX2tkv3FtNr1g1TvJ9941yddf0Z+d2I/KVN2
	pith/XUBoai70Fr1dZIXJ+EX8iG3e4YQ5Osgr37o0QTUA7z1Qa764XAq92tZo1hbz9Bx7L7YDfa
	zpk5mhOkGM5Tc+s4BtOwioVzl7P3AZmQXOfVWEWNxBrXseLBthFKyQJRbpzbgUXK2ekNT+RNYO4
	6+gA8KW/IDJRFclodpB2fGs7NHXHaB5jzzqBEGR1WKRVVfxlCxGx3vk+NAIrlOSEz3nI4OKOKVj
	9hJgwBMsXIOO/ZP6bPJONz36MwyOyt7DCudAMAhxzM0PAa//yHc+QcvT5/ry0prvnF5LvVO4eKU
	aPzE/fkygTMK49
X-Received: by 2002:a17:90b:50:b0:3b1:2237:3c93 with SMTP id 98e67ed59e1d1-3b97013ddc8mr1353958a91.18.1797506538420;
        Thu, 17 Dec 2026 03:22:18 -0800 (PST)
X-Received: by 2002:a17:90b:50:b0:3b1:2237:3c93 with SMTP id 98e67ed59e1d1-3b97013ddc8mr1353938a91.18.1797506537893;
        Thu, 17 Dec 2026 03:22:17 -0800 (PST)
Received: from [172.16.156.216] ([106.192.238.143])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78dfsm16082959a91.5.2026.12.17.03.22.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 03:22:17 -0800 (PST)
Message-ID: <0bd3f995-6a9b-46fe-80d8-805ec6fbbc28@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 16:52:11 +0530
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
Subject: Re: [PATCH v5 0/4] Add Glymur OOBMSS support
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: Sibi Sankar <sibi.sankar@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261214-oob-support-glymur-v5-0-7099b03ecc9b@oss.qualcomm.com>
 <3fc2b7c0-0e5e-4c99-b592-9dbf91028c94@oss.qualcomm.com>
Content-Language: en-US
From: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
In-Reply-To: <3fc2b7c0-0e5e-4c99-b592-9dbf91028c94@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NSBTYWx0ZWRfXx8PS7p7y3EYh
 bF1+C8uf+zjltfGDJhkW+vEO37lJ4MOpN7Nd90j5KUqfGAXniwDCXvinAmBq0hekRUJEjzzeKzX
 0n8Xu6gYNfJxy0llHqp5pHtUCbD8jLY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NSBTYWx0ZWRfXymNvC17HMyJC
 lri++n1p9tiECZ7vYLWgkR2XmtAHTLNonhyZqZQFrdgKgbDz9DtZR1EOb0QFdas1oy/tx10/x6Z
 uyqDTebYgIkEh+o75MUnXrQs9bb80y0wylMSJELMYqgLTh3upqWLsUOeD0E2aooATVol8lzi1S0
 16Ikf9ltAqcvxO360tr6wnsE+0Qyb+eBl3XJuCWXu8aXWa1zEmi7UM+cjf27aedcXIg71gAaaCW
 6lpUf3C04CFZFSyMEWUBXFMplDdHGZAhCpK8YkLw+hjGdrvvWxyYTayXiBx62QIWEtSJbUJ5dmU
 COs09+g2GL5N/BF79I2yrHUq02x42AQ5MYBCqRGCXixoejDbtbCSN7rIj0QTn/wl5251XNwjttO
 0D3XY+L89NHw0ksV94GFmUgF19l/0idN/r0T8oFzTWFlgkapPemkY6MdVjzGXidfXoHDjdkpU4G
 jeiMSc00sbY+wrKVhHQ==
X-Proofpoint-GUID: fAEp7UFvS3jRq3UTwMnwTyFgBapd8oxr
X-Proofpoint-ORIG-GUID: fAEp7UFvS3jRq3UTwMnwTyFgBapd8oxr
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b23c5eb cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=34DJf/1Gc890QmEutP7dog==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=QH5xXLB-KVDpLDTo57cA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170045



On 12/16/2026 8:55 PM, Konrad Dybcio wrote:
> On 12/14/26 2:10 PM, Anvesh Jain P wrote:
>> Out-of-Band Management Subsystem (OOBMSS) is managed by a common remote
>> processor and consists of two Zephyr subsystems:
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
> 
> I was thinking, can we reuse Shawn's work here and just plumb
> the driver data in?
> 
> https://lore.kernel.org/linux-arm-msm/20261201070137.360878-1-shengchao.guo@oss.qualcomm.com/
> 
> Konrad

Thanks, Konrad. Shawn’s series coordinates separate remoteproc
instances. OOB-TEE and OOB-NS share one remoteproc control path and SMEM
interface, so splitting them would need extra handling for those shared
resources. I think keeping them under one remoteproc with separate PAS
IDs is a better fit.

-- 
Best Regards,
Anvesh

