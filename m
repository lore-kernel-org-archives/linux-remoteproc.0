Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796880646;
	b=3YuoKf3dkZwRFXV2IlVDIauHnn8OsWnIPLrjncvqfUrCI7DBrPchmnkdt2uPHhEFn1jp
	 58WmduYvl0UlC7gseP576IQ0yMwIoFX7HweHm8SN/wYWdBEwxOUNKUT+eqHVpXF8yEYoy
	 wJCF3uMRhlshcNMOzC4VF3PJc26aSpDbqY7EYnn5hTfrPNKT6ro4G0qMmXuFIfNTOQ1bD
	 JvMYRc25tHqlPAdzTf1wcr7HuoMniFOzsroXDPfqJaQ7o/obQFFIhcwaVuVHGBpkBoa2o
	 795S3nvcRn5+ZUklJ+AESIIFhOYmMQMqsayjYzWR1fvOWkUw1AYrBhc+O58GB2Oe3kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880646;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Zn9OaRMoD/zwGh7CEjSJCwPh9l/mtS+iOLdJeKCR1wg=;
	b=HI1AdNPr7pUSamXhH0sXdBMxlRS+9H6L8H3jGvrron1WAECXHKegpTHCq0Ie9EpgDpCB
	 w2QTWNJtlDadFVCnf4vDTmQY51nuLYIvWKfcFm42NOtDxja+a5a4B7q3vHqPwH/jSQWkM
	 2y9del3HMjgwgTE1p2fXIzf93Z5RKZfepjcHPFiJ8L+/mis9pOy30QkO3XTgy6FkqU9bp
	 DRcTNtdnVHMmmoMfQFJ+OzSqbzwja4pRxBtKEBwUWp+ywCZUagiRMjna560u4L6rNPZwN
	 UqD9Vz6MsZzlbEAkK3Q7nDzBZaANTPsP1qF+Ytjft9a1elED0XLfaB81JjY6EOizhsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RYaTJhrc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OQf73OkW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45137606A31A
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 05:30:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45137606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RYaTJhrc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OQf73OkW
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9NP4LZ2749104
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 05:30:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Zn9OaRMoD/zwGh7CEjSJCwPh9l/mtS+iOLdJeKCR1wg=; b=RYaTJhrcX9fGq6Ra
	qWNAP4v/QgQJGZZAQ7oQIzL6V+zHOTna4//2u62vZIEzedlkGOouIHfd8zFUbSmZ
	pevO5gq3G9sy2N6TlGR1BRxRpkb1zzBIdsUTOhDzQkdtJc1WaAJKofIdYHHJxc8w
	qYwfvjRJspZ+UVeCtgh2GGGJdvw25scPdXzMawnfZbDY4sQkXrl6B/cUb05ZPIgZ
	Pb9WA3XoYAWeoovV5fkfqWt7HcD3SiFPsYkxj75G+snx2RCq8KeJf7gQesVeEUo+
	EstVM8RACf5zIQy2xt4LXl3C5tdoXEKksKZTGYGFUbn3gQndjl1z1jDClkKA1h8c
	CDb/Iw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb3bamve-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 05:30:45 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f053f9631cso5219575ad.1
        for <linux-remoteproc@vger.kernel.org>; Wed, 09 Dec 2026 21:30:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796880645; x=1797485445; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zn9OaRMoD/zwGh7CEjSJCwPh9l/mtS+iOLdJeKCR1wg=;
        b=OQf73OkWv48OkV9AnGust3kRasGu0D/a7s8oU661dTRcOE1b5iGn3b5hs/2xGxfjFY
         ovsdwDaLkJXJJ6ynhGvjxM7VbSERneiyyrPEgPHHxFEAA1JThpDU7cN48PgheJVW/nKV
         aQ48SwOQglhspI1E/uGPm5Mam6j2xNGO3W7kbds5cep7266/jf0xsJOuEk5BWhEgE0JV
         ORbDKlwR/UzEAJdUwqPy78BRJUxskE3uqPMovlHOi2AJb0jFsPL7gQEj92XQIfE4Ohv0
         VjOhWR/WmFbir/mc+S7YlF/X+DihggqDeDrk6ZvcjfhRbOHDqW9PyYMLXS3vYrEgNaq6
         0H/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796880645; x=1797485445;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zn9OaRMoD/zwGh7CEjSJCwPh9l/mtS+iOLdJeKCR1wg=;
        b=Vy0Ygc7cOhWhatNleaol5PHgQVAO3zfBT6XNbkQTnz/Jp2CJ6EHpeGPF3hnOVOkKij
         csyNVSMA/c/V09OI6b2G7pdN0LhXMo+xDEAshYm8t7wBRI57OXpRdgorVvR6v6dYl0Ae
         L8iDNdj+vGFVE8GwnYnuEA2hjeZSO3i1Aj6b2retfmNcMo4MFg+jL88dp9dENLJ585tW
         fgfbPGlX7gAcrA9+t505aKHMRzo+nuXeBDk+lRvNHhJcLRbKWsnQBNruL8NOaKzxaVNT
         iRx8k6avqSCqNfGXQXWHW+lqpaFBGnrWD+9QYPIngb3MBKWx7Ofzo6y+hT+h91HPAej+
         Ri6w==
X-Gm-Message-State: AB4q+uFTwkqXuNXIsImvyrVUkCPxOIFIVltkdufiPBQwjgluE3jX4t1x
	Mz4WTCL2sR9sKUVGu7IjjnyloR/yXcuoYDo0tdaUKMT+2+pZrmxQOTGHUCKzhP68lLgMXQaZh8M
	aNiEEGZtWtJ+U6or8A9WXB/aX+HkOOdr1x9jGzL8yFUjDSImaWgRKnakTwFtsjxUvNENK2F/Z
X-Gm-Gg: AZFdTZeB3qofMun5zTm9P3iIEFtHOZV+LpKKtUrzVxKIn8JK1eZpj4knZ9ypW+mJzF7
	jJpcz+ihGFlg446sbT4EHKppwfd5/DsY+6ftZNLjyA28RIXYfD9aJSikYsEVJAZNcWbeE2VR25M
	BYXsF/n0pasJlrnl/qTv7v5/axOlGIMl8EW6EehxS3VKLpcCrSuhDl0wtfw6vFVSXCfxwSoxmU5
	xtVzoOKXvqWLzDzeq1tv9iDHelEb/hg48PzDp+WVkLVl8ZigFu27f+Am9B2UKUYe/CXp6AvdtHr
	NExYRwuNaDOjltqPK2j4oXR+Qaiw1kp0Wlp2Uaqi9cYyKFHY/V5ZsKLDfeDKKsv9e30j6xC/Ldq
	EyrRIRGtfSNJd631Lpm7+G4YEJI+Qyg+JmxnNgjsWogyRi01AppFlzAQOJtbHHQjqZr3kpDr6jQ
	aJFGxdyK9Bf/b6/A==
X-Received: by 2002:a17:902:e542:b0:2ef:e32d:f476 with SMTP id d9443c01a7336-2f42c3f98e7mr54073825ad.10.1796880644856;
        Wed, 09 Dec 2026 21:30:44 -0800 (PST)
X-Received: by 2002:a17:902:e542:b0:2ef:e32d:f476 with SMTP id d9443c01a7336-2f42c3f98e7mr54073655ad.10.1796880644422;
        Wed, 09 Dec 2026 21:30:44 -0800 (PST)
Received: from [192.168.1.15] ([203.212.209.163])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4683eb31esm1092365ad.65.2026.12.09.21.30.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 21:30:44 -0800 (PST)
Message-ID: <c9cb6609-0064-4b6b-b559-838c7c8ea3c8@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 11:00:40 +0530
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
Subject: Re: [PATCH] remoteproc: qcom_q6v5_pas: Release DTB firmware after
 loading it
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
Cc: linux-remoteproc@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261127064025.1948456-1-gopikrishna.garmidi@oss.qualcomm.com>
 <179630942234.3310566.12465022023187939621@mail.ustc.edu.cn>
Content-Language: en-US
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
In-Reply-To: <179630942234.3310566.12465022023187939621@mail.ustc.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyMSBTYWx0ZWRfX5nEArrETocSd
 bdK/cFXXf45DCZgUfowc0dORjuueUc8P7OO0GLDoCOMSwWAQx9kguUAx5Gonph/kuUumBu6BE9Q
 1cPyCpWdwqauFJOQC4VQwG9EOEFoFxQ=
X-Authority-Analysis: v=2.4 cv=WYSZ+EhX c=1 sm=1 tr=0 ts=6b1a3905 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=VoKiTeCIJavVAOBWSpAthg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=mylT7Q10B8vYTgYzvqIA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: o8AQpWHvVCbtxLYAkomOTYjDz-zol1Vb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyMSBTYWx0ZWRfXwf7sxMzBP6zs
 LjdFAXL2eGuAMSRjZj9HPXgnSS+clxOHIU4CdBSz81INoc2Tdrn7k/G2tPtNm0MiPiZ4Ew9/iJP
 izAO8NZv8wSd1cSyd3w3hF5UZ0/JXbOwVFr7BCRTtLLykyUh3olxkNR26NmtwxkAYbt2wIZ6dS0
 MGdiENgMWuLkx+JIeyjtRZWcTZeA1AmcuV/BQZWkuS/FYXiDcKkvt7xDzmiHpdGAylJb7QGBIN6
 pZ9VcffM7yeShlSSDqGSf/4DcYCww1nBKsyn6YumXQkvvpvxZmQ12DgQHSg7jCLkElNqKfOvIE4
 CG19szcyt/PWf9RHZtecqcEvyFrxAsl2GUvti7V2jtnK0x2rXW7vC7P1GSi8RA9vZdnsNhKYuUt
 /aOrAGDDfGZnXn3k5TppeqDIuUngALuykdsihh98rHbkucVg9K0kH0Dfds6EzdQ8JSWpo/MEpbo
 WiFXD3vvLlfH/MXG+hQ==
X-Proofpoint-ORIG-GUID: o8AQpWHvVCbtxLYAkomOTYjDz-zol1Vb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 suspectscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100021

On 12/3/2026 8:20 PM, Qianhui Xu wrote:
> Hi Gopikrishna,
> We sent the same change on 2026-10-27 as "remoteproc: qcom_q6v5_pas:
> release DTB firmware"
> (<20261027132944.242550-1-xiaqinghuan@mail.ustc.edu.cn>).
> Our version releases through a local variable and drops the
> pas->dtb_firmware member, so the pointer cannot be used after the image is
> in the carveout; yours keeps the member and sets it to NULL. Behaviour on
> this path is the same.
> 
> I would prefer to keep the earlier one, since it removes the member rather
> than leaving a NULL-valued one behind. If you think your form should win,
> please say so and I will withdraw ours.
> Regards, Qianhui
> ---
> Prepared with AI assistance (pi coding agent); reviewed and edited by me.

https://lore.kernel.org/lkml/20261022-b4-qcom_pas_dtb_fw_release-v1-1-d92d84a05544@oss.qualcomm.com/

Thanks,
Gopikrishna

