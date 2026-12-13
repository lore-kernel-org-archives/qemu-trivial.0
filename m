Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD488606A31D
	for <qemu-trivial@archiver.kernel.org>; Sun, 13 Dec 2026 21:43:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IDbCmke9;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aJlVNjt6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-trivial-bounces@nongnu.org>)
	id 1xcrLM-0002ai-B4; Sun, 13 Dec 2026 16:42:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xcrLH-0002Zt-MF
 for qemu-trivial@nongnu.org; Sun, 13 Dec 2026 16:42:54 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xcrLF-00048h-NG
 for qemu-trivial@nongnu.org; Sun, 13 Dec 2026 16:42:51 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BD5jJDl3782780
 for <qemu-trivial@nongnu.org>; Sun, 13 Dec 2026 21:42:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 bnFlfGVCdj1yIyiOUc3tTDu7hFoQW8ruLpKxe0N9zI8=; b=IDbCmke9AkrgEPGn
 nSSTIou8pyJwS4Ysq54Ac4BMU1GRMytfDG8ncn6yYZAQGVdlp63X9nK/VVPWVmXF
 eJmrOD3t9dI7QTxmc54nefQKODf41VuM5QWAHs98y+AzQifHAiws9kIBkwnpbqqe
 hyZTFK6GVfJRa01HLKCHt08vvtZECgjQK2Sp/wID0DBY7RU7DApPAzmYH/ez05yF
 xx4tzmjlLdydd6v7ydsQUWT4b90RH/mhQrVfaX2RQ8RWrDE19z92UdpmrkqVvuTa
 IgFmE0yH/8iV9BNhdRHE/9O85xiPg0LkjQQiMowcLvft8aUO1rkNJvlu0JcmjVV+
 qxjllw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfrkjvp-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-trivial@nongnu.org>; Sun, 13 Dec 2026 21:42:46 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-55fc89a25dcso9231791cf.1
 for <qemu-trivial@nongnu.org>; Sun, 13 Dec 2026 13:42:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797198166; x=1797802966; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=bnFlfGVCdj1yIyiOUc3tTDu7hFoQW8ruLpKxe0N9zI8=;
 b=aJlVNjt64B2CRwYhaCTHMFN6zB7zMOR3OEkqvKyKLDWN291N1bRSm3ZhWr+uXOO/S0
 tAXbn8Nud5xzgA5kV//EkCIbCVSwb/xcVdvtmc5eQlm4kI0kcRVaQHeaCYnWu5XbXnN1
 sgvL03ZHqwMnukmiq4tebdgf5kjZ/Uul6uH60iVG1ptz/cKH8O/Fxy3zYLRLNSKNhz5W
 Dj1bQGAJhZ+SIwj5cX+3UUPfubiKqdf2dz5ufqQTEZuy+6dftDjFeZ2KGOEwkjVVRrvu
 19FvA+j9hKCrDOqGAveprod2Jz9M7WiC6Ja8xaWGUNNm+GM2c4xbItgE/vMQCJcp0JbK
 dmVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797198166; x=1797802966;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bnFlfGVCdj1yIyiOUc3tTDu7hFoQW8ruLpKxe0N9zI8=;
 b=bvFyu6l+3EK5X3q5dt/RAhH7HgWIbHMyDRbX6uOE+yXmjywyLG7Y9i3FOFhqgIEuLK
 6KGWhgNuuKLdjl/fhortUvd7/QIIxwBkZhMEkhJgyQczsEbk2XY1H/ZZ4vX+YRl6Mm8j
 Xdj5sndXei6H4XG8ts7YyiWtUdCZbEKg85dKkyBUxwBGVuTU17or/FRq159X3YVgWvuS
 NC5hJpkfscHZBjtxuZd0G5mnRWZIF+yV2yLcwlU1msFdVUShDhD7/GOAl9yChFRi+vRn
 UFCrRX9QybfKmhvyg9rOcILH5J4WNznQ2MbnLmsFKvSOpvqgxr754vC0Bgz0yJCrz6Jd
 mugw==
X-Forwarded-Encrypted: i=1;
 AL+hErGdV3VQkZit3Ou0ikHbSrqstKTViQCAKQEl3tZ/2De5bU3Sj+UzlnSenV5p7tYeaRnPag5UooRWKy+NLsI=@nongnu.org
X-Gm-Message-State: APuU4Z+GKbeJ3Z+ofCt0HSeS6aDylHlgnabuBD9D/kCd0yY/1q5PueEY
 4lfQrjqoGesdjG34xSf78hlIG3RkU7VTHyp5SAoxpdWoId2nB+QEzjmvPL/W89EpRZoNDs1GReD
 sDuqgv22o3D+K+OCleXrT2k0thrxyCZjbSR6Czz/xsqn+VXdPgeRV3ODc9XZt
X-Gm-Gg: AZFdTZdDvjb3nSqhWJpdTu1AAyzUKojmXh9wUjr1ZQ2x8e48+D/Nj8NUf92fawnVJ4T
 KZ97JS94jO2YYtL8wexgW3QAl8yUDqpFaqIq4MF3li5rprTjKgaLLECIsLEymZupRFdTXZUNgJ6
 gaGbQl7Zp9N/c9KOBZI1wYWtCNnFq03A9+b1QmMAbzD7WgqifieY1bwDKCAdEnZSlSpuf44Cc0u
 8OjEDz6sr2jAUwaXNqs+jeK2yjMjrza6lhXa/Tm+x14lHvZdz0+UQKcqByrjeH84E4Bb1vPHw8m
 swDZ/d91vlAKokWe8Xu6jPO+f2mlWsVKcRmHUAZlYopxlpLe1H4ovMsClul+HKIaYSwuHI/NBw/
 zZzrfHSePNGVi0d85+RNqOuiR4GnGC7ouAGjdtPOAxqxBvtcZX7sMJd264EasdyRSPDsVXBixsf
 nDohqwhMEUJ9/yV/a3BQ==
X-Received: by 2002:a05:622a:1a88:b0:536:6fc4:41fe with SMTP id
 d75a77b69052e-55ea6b5c0famr99445561cf.29.1797198165804; 
 Sun, 13 Dec 2026 13:42:45 -0800 (PST)
X-Received: by 2002:a05:622a:1a88:b0:536:6fc4:41fe with SMTP id
 d75a77b69052e-55ea6b5c0famr99445251cf.29.1797198165352; 
 Sun, 13 Dec 2026 13:42:45 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64cc9ccf2sm5721401f8f.41.2026.12.13.13.42.42
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 13 Dec 2026 13:42:43 -0800 (PST)
Message-ID: <242214f5-65f4-47ac-b530-6df5ed70eadb@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 22:42:41 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] gdbstub: avoid reporting stale register values
Content-Language: en-US
To: Richard Henderson <richard.henderson@linaro.org>,
 Florian Albertz <git@rlnm.net>, qemu-devel@nongnu.org
Cc: =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 qemu-trivial@nongnu.org
References: <20261213-fix-gdbstub-register-request-v1-1-65351dd71e95@rlnm.net>
 <9cd387b0-0719-4e4d-8e4f-84e5f0967c51@oss.qualcomm.com>
 <f4e6c11a-17db-49e5-9df4-acbd86f507be@linaro.org>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <f4e6c11a-17db-49e5-9df4-acbd86f507be@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA4NSBTYWx0ZWRfX0kzUe8F1o1Ld
 1swYnaQPHE94j6Rr6OUt2xis9XSxn5FYtQzf3XzuP3eJTX1hSEHmlgLG4kAsEFmzQv+1TENguWf
 8+s+qiQXpezsa66XCa6C4TsCb5lHfqJHyTH4tphgGwg6Xr6Xu8ry2qcbu+vj8QZkhJ0Dx39NJWd
 +jH7xPbxmWbYYppszr0duESaUu6SO8gFl31mTsl7wR1jeQ0PAtG9MHuupTINzgMSQdDgI7YpsAJ
 SVtpn0lrDkjCbchuFTdBTFgkDfLx8jmJWKk5NLypKI5BLME8HSS9lugNYD38xROQWQR3LWlUJ4A
 yVRko4DcKB2h6GuVDtyJicbPGFvRW61uO70shfM+6/jfCUr0yQG1nR+dsB5Bwd5K7Q1EsEr05xA
 YzOm+v9CAm7KfrRgGLKbSBDGUpLDjptvMlINKBPjy00uwYrei3RYcSVI1/QqLS6V31s05meWa1u
 W/uRzzJhK7ZpdQ8GFjQ==
X-Authority-Analysis: v=2.4 cv=AMzCycPh c=1 sm=1 tr=0 ts=6b1f1156 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=p0WdMEafAAAA:8 a=VwQbUJbxAAAA:8 a=vn0uIduhAAAA:8 a=EUspDBNiAAAA:8
 a=pGLkceISAAAA:8 a=hRR8YVeGok6tQhmiX5IA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22 a=p9KQk5zEyKAniJv7wgcL:22
X-Proofpoint-GUID: jwRBgfLF8Gy2rt7Cau5gV2_tetZAE-5M
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA4NSBTYWx0ZWRfXwcWyxQtthy8Q
 HMzZVlB5AVSZPUqpjsQGuhceOKmja74Lh5h2sgvdY1UQF0+7ML9hvLGqtD9SSFphL3nsoTtx4OR
 viTnuO0Wu1zP2FxwnMAyVzXYcGx2wZA=
X-Proofpoint-ORIG-GUID: jwRBgfLF8Gy2rt7Cau5gV2_tetZAE-5M
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130085
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-trivial@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: <qemu-trivial.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-trivial>
List-Post: <mailto:qemu-trivial@nongnu.org>
List-Help: <mailto:qemu-trivial-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-trivial>,
 <mailto:qemu-trivial-request@nongnu.org?subject=subscribe>
Sender: qemu-trivial-bounces+qemu-trivial=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 13/12/26 20:58, Richard Henderson wrote:
> On 12/14/26 05:04, Philippe Mathieu-Daudé wrote:
>> Hi Florian,
>>
>> On 13/12/26 12:22, Florian Albertz wrote:
>>>
>>>
>>> ---
>>> When connecting to qemu using the gdb stub, the lldb debugger uses `p`
>>> messages to retrieve single register values. This is in contrast to
>>> gdb, which always uses `g` messages to retrieve all registers at once.
>>>
>>> Due to a missing `cpu_synchronize_state` call, qemus handler for `p`
>>> messages currently reports stale values, resulting in broken lldb
>>> behavior.
>>>
>>> Some additional information (including packet logs of comparable gdb
>>> and llvm sessions) can be found in the linked gitlab work item.
>>>
>>> I failed to add a test because as far as I can tell, gdb only sends
>>> `p` messages as a fallback and I found no easy way to provoke it to
>>> send one inside a test.
>>>
>>> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5157
>>> Signed-off-by: Florian Albertz <git@rlnm.net>
>>> ---
>>>   gdbstub/gdbstub.c | 2 +-
>>>   1 file changed, 1 insertion(+), 1 deletion(-)
>>>
>>> diff --git a/gdbstub/gdbstub.c b/gdbstub/gdbstub.c
>>> index 38fe56a5d3..b5b4984948 100644
>>> --- a/gdbstub/gdbstub.c
>>> +++ b/gdbstub/gdbstub.c
>>> @@ -1247,6 +1247,7 @@ static void handle_get_reg(GArray *params, void 
>>> *user_ctx)
>>>           return;
>>>       }
>>> +    cpu_synchronize_state(gdbserver_state.g_cpu);
>>
>> Indeed. Someone also sent a patch for it and we were waiting for
>> a reorg from Richard.
>> https://lore.kernel.org/qemu-devel/2a5309b5-41af-4166- 
>> ba03-67bccfcdea18@oss.qualcomm.com/
>>
>> Richard, should we proceed merging 20260920023640.1861-1- 
>> bodenrandin1@gmail.com?
>> That would be a 1-line change for you when rebasing your work.
> 
> What have I got pending that would have been blocking for gdbstub?

"accel/tcg: Use IntervalTree for breakpoints and watchpoints"

> Anyway, sure.

Thanks.


