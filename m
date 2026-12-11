Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979263;
	b=fGRJSAKFWZYInTaJuVhdpWOeFG7O1KZeXyb6gYqS+KzmeCyaKo0XTVpVxUhjjGbbl04B
	 FDbm0lUhyeS8aFJZ5PIwMiylJkIptwOcT1WECAedIJgdqQvJ4IX1s6q+9O5Bw0F3isOq3
	 1JhYz6v2Deqtzr4zO7w6T2FBuH4P6c50e0/VEkQS4EBYYacGZlnGxHJ3qaozxIN3iKvO1
	 bey1uYuMVZngnlToPoaFahAuvl+hi7zkoKTASa1ajn51iIscYsGhqJ/4f/Uang/TPAwtO
	 UNDTMQ2pX3nrTCzrznwFTjbjC5Fns/lvF/XfQOHo0yGwXM7sULeE78fQ+9aUUF057GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979263;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1Bzk+ChG6gQCKXepcGi/18m4zCXjf2sJBEr6SwkC254=;
	b=PToGOHKDWWNhy8k4xGowd9/mJb+AfSfJaILn2sekqMkr8XOT/D1VWlk70iqepBrK7Ifv
	 jN3pXbQQm9xuPc2E/Qz5tGVsJv0EN4Y6Ig/06mVthoXyeq7Qpl5z7D/lnV19PeBHifQVI
	 ekVy/qEGsXA1tODkAlheoZIOmnHnKMRUHZsvsh0HpS3hVSJ4tjvnhTbutFVT+/i1mXxFb
	 wSjUXegUKlfCL6RN+4KB6PqfRarCH/AAnjwdketv8eb2QFyG6L1iB3UZvbRWIOu1VDlQj
	 IWjVHV07aaH5+6iXfdND0r5T9U/M68EYj3aboW09+eReN05uirND0sPE9owafbtRP0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DgfW4q+H;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EXrHnq61;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67FEC606A69E
	for <linux-remoteproc@vger.kernel.org>; Fri, 11 Dec 2026 08:54:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67FEC606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DgfW4q+H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EXrHnq61
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p75C130775
	for <linux-remoteproc@vger.kernel.org>; Fri, 11 Dec 2026 08:54:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1Bzk+ChG6gQCKXepcGi/18m4zCXjf2sJBEr6SwkC254=; b=DgfW4q+HW1Zvu4w2
	55J+onpFAqwqvDy46l6o4fI7zRR8Z2ZGDNzBNv2af64M+Ex3lPsuKlmniQwRdoyt
	95L/bCPxSHv6cVbTO4CVHalwIQmi6A6T5nrXMbfNfY8X65Qs+yYhu/QpbMb7UKLW
	lxBasniwFexRVe/6YJZ9lsOTM1pR/HKtwQ4007Vv5S8cC+X7V74L+LR1m8cypDus
	2P3lk2a3WiF+U1B39yFznFe19tlC3kfqhk8OF2UwyZ6DzTUyghFC5ynSlp9QHIru
	qNjsuWXV1UbNVtorzoCl8J4jwWJLjWZwExxGtPNWFmoARCe/YaNlOg2t3814i9bm
	fb2Ugg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8ghh4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Fri, 11 Dec 2026 08:54:14 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94965dfec53so15590985a.1
        for <linux-remoteproc@vger.kernel.org>; Fri, 11 Dec 2026 00:54:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796979253; x=1797584053; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Bzk+ChG6gQCKXepcGi/18m4zCXjf2sJBEr6SwkC254=;
        b=EXrHnq61J94lCfzoYobbRJjVGvlwhwDaZcfKAT69MzM76F6S5D6sa29NA0cYDKwP1u
         9oGiDESEC9Fig/8zrSEaDJT463Qhy+OLDzlIfm/7SyS69Q3p5vm+zzJnhPFKOwoICqnh
         ZdlXOlPr80n62u4hE5mt5RUpMLsu+JUjJ61pSr4QjZSWswWWbnjAbNRhlCkePOcyDi2t
         GGOjrcES9M/ACxav6cRPS4f53MFrs6jrwlLmKhQ7DjSJ5y07UOD0JDAC4t06xwfA4i6q
         t1WN2ac//S5fBDPyeMSBMKbR75ncQPN9U9rfee4G5qP0iaIqibtxilHWz7weGDnV6xTi
         sFaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979253; x=1797584053;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1Bzk+ChG6gQCKXepcGi/18m4zCXjf2sJBEr6SwkC254=;
        b=fY8T94TLJM4riuEFmiaJ3At2YxmOdVoohySXTjaXiVbaj4bU1Z1U5iG59NZ+bDdMSF
         lUhBHcRjrqoAI1Pjsp6a7oRA8lUrJR0N4q4T99fyy6lLzceYH1uqw+ylgaZ8WtIF6VIh
         n3FR17popswgvANhDzGR/kkP7dEMCulqWM6F12YzBsAPiRSgxrntIsasyfEvUVyorU0K
         P6cEPuIOxPx8wiFLVnqIlfVxolwnKNc2WND6Bktq7IOWIRHbQh5PmEq/SDfU9yEf7HX3
         IVyGxB4Am2yoEZj8Y0AKknPgRc2ykC20+8Hil52cgJlrsTh0UEVbNDEEZ0DK4i/Gzuku
         bPsQ==
X-Forwarded-Encrypted: i=1; AL+hErELlz1Qqpri9YhuHW+gCq9yjWm746irwZpLrWSpTxEqxXcn58oMV+86PvSS2yR04WNV9tcZKqgPRuVDraERi4wv@vger.kernel.org
X-Gm-Message-State: AB4q+uEaRlgMAW3sclPk44lr/QVXQDHMx07QU/EMmznSDPjiS8BTwqAT
	t6Xp7ha8k9in03fu4EHE9S5rAmuA6QYE1Ipf3vh/wZEoDvwCrtGu66rCmif+XTUS3MnUsFp5DAN
	bKNOJFKTGwloAPC3lJ9P4o5pIb6vCGVHShFTy7sol4Grus0vDw8iCCpmwSHmrJ7lZ2yNAVT3x
X-Gm-Gg: AZFdTZedh32PMrz/eoxXavCmNARABWmAq4bJ4uDQdlQksg3Oo5H0/blWY+9LKoaDESL
	1n+1hM46jSh3UK6L9rDt234sI0LD/CAxYXZmbXn6riPCTpLfr8j/EdFKFNN1685jPb5Kbx+2IEX
	aB3shKZ+goluf+iwddxyJaZsuIGXBhEgFZb1RCRostXVYMqXvX+GMDdxmMz2C18C/ILh7BENdBX
	G/cGsxIrpuhNTM9Ersl7acG23CEQaI+J5VEviWcDEa9D9rghf1CAWa7vdTQp1WUfxvlEUFbDNWy
	EtkoxKwamZ9MskJbkogsYTmQwWqsdr4g5p7WIjvh8DfzasHAEAsfsnutPdvjZg2cRPTxUVfRE9f
	gS1Gf49BX7AuefMdPRyJmmIoQOrGAciTceeqytvbZQVNYZXzhjuJoDGd8SOrpo4RULQyKgwc=
X-Received: by 2002:a05:6214:1943:b0:921:2dd3:19c5 with SMTP id 6a1803df08f44-923e4a1bc1amr38893476d6.2.1796979252565;
        Fri, 11 Dec 2026 00:54:12 -0800 (PST)
X-Received: by 2002:a05:6214:1943:b0:921:2dd3:19c5 with SMTP id 6a1803df08f44-923e4a1bc1amr38893036d6.2.1796979252024;
        Fri, 11 Dec 2026 00:54:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d097d46csm56936266b.40.2026.12.11.00.54.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:54:11 -0800 (PST)
Message-ID: <79c913e4-286e-417d-ac5e-1f8449af2778@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 09:54:09 +0100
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
Subject: Re: [RESEND 2/2] remoteproc: qcom: Skip unregistering uninitialised
 SSR subdevice
To: Lee Jones <lee@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Alex Elder <elder@kernel.org>,
        Rishabh Bhatnagar <rishabhb@codeaurora.org>,
        Siddharth Gupta <sidgup@codeaurora.org>, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Alex Elder <elder@riscstar.com>
References: <20261210201321.3595380-1-lee@kernel.org>
 <20261210201321.3595380-3-lee@kernel.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210201321.3595380-3-lee@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzNSBTYWx0ZWRfX9nIp0S/9D5pp
 +N6s6kj+a8LM4NgYBsvZOU1N/4q/XZ85BkEbjXthC32Ph1O/He3GTQDyVx9sNCYZvS9MiWq/MW9
 zpWUFONcAXC47GVveY7W32xslxzAcGC4r2Peprx4I1FMbCrlR8yJXdM5NzjjuWLUC0IdH9Hvdym
 E2CK3APW0KHJ9TdNeIxUuCPfVd9xylCqfzkZ0yfmuo1Wlr/AVk7vKmQiyITf/7vBh2yXGi4XZ25
 f23IvtNMnEajJAJUoManSGKYqVHsF95QwpPxU4IGrCkHU2mnEtUumLn8S/pwEVz+COpixhOrX+3
 XB1x8jdyjUhtjgteHUzqaEwU7CNfNJkOLJ9OLhE9iWx6072LDg6CqwveYu3rcbESll3trTxrLCz
 lY83KEB4YpPjGWfm9ZbOsIKgQ4gWpf2t/tivO+Ee/IJxmMqVfHhiq1A0Nzu9MiKgdIqA09KHHjd
 Gi4rW6IGLCKDoEIoktw==
X-Proofpoint-ORIG-GUID: 9j3a4_J9ZX_oj_PxHpbAsekSVontDxx5
X-Proofpoint-GUID: 9j3a4_J9ZX_oj_PxHpbAsekSVontDxx5
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1bba36 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=ee_2aqc6AAAA:8 a=EUspDBNiAAAA:8
 a=5itxl5X9QrTMCbPYAIgA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
 a=GvGzcOZaWPEFPQC_NcjD:22 a=VOpmJXOdbJOWo2YY3GeN:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzNSBTYWx0ZWRfX4VPcMG2i+l7+
 42rPNKEmHTlj1JvtLo0b0UI9rG/R0UvQ7q5Dafs7nux3XFfsgSDJnbMwcalM88wSOe1Iyzlzn1C
 kM7Lb+jTH0HwW2xtv/WOx9xd+Xm+nNI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110035

On 12/10/26 9:13 PM, Lee Jones wrote:
> If qcom_ssr_get_subsys() fails in qcom_add_ssr_subdev(), the function
> logs an error and returns early without calling rproc_add_subdev(),
> leaving ssr->info NULL and ssr->subdev.node uninitialised.  When driver
> probe unwinds or the device is later removed, qcom_remove_ssr_subdev()
> unconditionally calls rproc_remove_subdev(), dereferencing a NULL list
> pointer in list_del().
> 
> Guard qcom_remove_ssr_subdev() on ssr->info being non-NULL, matching the
> GLINK and SMD subdevice teardown helpers.
> 
> Fixes: 5abfe5cf0b83 ("remoteproc: qcom: Add per subsystem SSR notification")
> Closes: https://sashiko.dev/#/bug/linux-5594c348-0c41-4482-b001-481878256d30
> Cc: stable@vger.kernel.org
> Reviewed-by: Alex Elder <elder@riscstar.com>
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
